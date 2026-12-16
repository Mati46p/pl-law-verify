"""Pobiera tekst aktow bez zadnego tekstu (results/pokrycie_tekstu.json: zrodlo brak) i aktow z diagnostics.akty_bez_tekstu.

Dla kazdego aktu: ELI API Sejmu (metadane, text.html, text.pdf). HTML merytoryczny -> <dane>/html/RRRR_POZ.html,
w przeciwnym razie PDF -> <dane>/pdf/RRRR_POZ.pdf (pod OCR). Wynik: results/brak_tekstu.json
{akt, pobrano: html|pdf|nic, przyczyna, wynik: ma_tekst|brak_tekstu, zrodlo_tekstu, ocr_stron}.
"pobrano" = plik na dysku, "wynik" = czy akt faktycznie ma tekst (OCR ukladu w <dane>/ocr_uklad albo zrodlo z tekst_aktualny). Tempo 1 zapytanie/s, retry z odczekaniem, cache surowych odpowiedzi w <dane>/eli_cache_brak/.
Uzycie: python tools/fetch_brak_tekstu.py [--dane DIR]   (domyslnie LEAN_PL_LAW_DATA albo ROOT/data)
"""
import argparse
import json
import os
import pathlib
import time
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
API = "https://api.sejm.gov.pl/eli/acts/DU"
ZNACZNIKI_PUSTKI = ("patrz oryginał", "tekst w przygotowaniu")
MIN_HTML = 3000  # krotszy HTML to zaslepka ("patrz oryginal"), nie tekst


def lista_aktow() -> list[str]:
    pok = json.loads((ROOT / "results" / "pokrycie_tekstu.json").read_text(encoding="utf-8"))
    diag = json.loads((ROOT / "results" / "diagnostics.json").read_text(encoding="utf-8"))
    akty = {x["eli"] for x in pok["akty"] if not x.get("zrodla")}
    akty |= {"DU/" + s.replace("_", "/", 1) for s in diag.get("akty_bez_tekstu", [])}
    return sorted(akty, key=lambda a: tuple(int(p) for p in a.split("/")[1:]))


def zrodla_tekstu() -> dict[str, str]:
    """akt -> zrodlo wybrane w results/tekst_aktualny.json (lawcodex, ocr_uklad, brak...); pusty slownik bez pliku."""
    p = ROOT / "results" / "tekst_aktualny.json"
    if not p.exists():
        return {}
    return {x["akt"]: x.get("zrodlo") or "brak" for x in json.loads(p.read_text(encoding="utf-8"))["akty"]}


def stan_ocr(dane: pathlib.Path, st: str) -> tuple[int, int]:
    """(liczba kolejnych stron p-1..p-N z niepustym tekstem OCR ukladu, znaki). Przerwa w numeracji ucina liczenie."""
    kat = dane / "ocr_uklad" / st
    n = znaki = 0
    while True:
        f = kat / f"p-{n + 1}.txt"
        if not f.exists():
            break
        t = f.read_text(encoding="utf-8").strip()
        if not t:
            break
        n += 1
        znaki += len(t)
    return n, znaki


def ocena_wyniku(res: dict, st: str, akt: str, dane: pathlib.Path, zrodla: dict[str, str]) -> None:
    """Dopisuje do wiersza: wynik (ma_tekst | brak_tekstu), zrodlo_tekstu, ocr_stron.

    'pobrano' mowi tylko, ze plik jest na dysku; o tym, czy akt MA tekst, decyduje to, czy z pliku powstal tekst
    (HTML, OCR ukladu) albo czy tekst_aktualny wybral inne zrodlo (np. lawcodex)."""
    zr = zrodla.get(akt, "brak")
    n_ocr, znaki = stan_ocr(dane, st)
    res["ocr_stron"] = n_ocr
    if res["pobrano"] == "html":
        res.update(wynik="ma_tekst", zrodlo_tekstu="html")
    elif zr != "brak":
        res.update(wynik="ma_tekst", zrodlo_tekstu=zr)
    elif n_ocr:
        res.update(wynik="ma_tekst", zrodlo_tekstu="ocr_uklad")
    elif res["pobrano"] == "pdf":
        res.update(wynik="brak_tekstu", zrodlo_tekstu="brak", powod="PDF pobrany, OCR ukladu jeszcze nie wykonany")
    else:
        res.update(wynik="brak_tekstu", zrodlo_tekstu="brak",
                   powod=res.get("przyczyna") or "ani HTML, ani PDF z ELI API")


def pobierz(url: str, proby: int = 3) -> tuple[int, bytes]:
    for i in range(proby):
        try:
            time.sleep(1)
            req = urllib.request.Request(url, headers={"User-Agent": "pl-law-verify/0.1"})
            with urllib.request.urlopen(req, timeout=120) as r:
                return r.status, r.read()
        except urllib.error.HTTPError as e:
            if e.code in (404, 410):
                return e.code, b""
            err = e
        except Exception as e:
            err = e
        time.sleep(10 * (i + 1))
    raise RuntimeError(f"{url}: {err}")


def merytoryczny(b: bytes) -> bool:
    t = b.decode("utf-8", "replace")
    if len(b) < MIN_HTML or "Request Rejected" in t[:500]:
        return False
    return not any(z in t for z in ZNACZNIKI_PUSTKI) or len(b) > 20000


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dane", default=os.environ.get("LEAN_PL_LAW_DATA") or str(ROOT / "data"))
    dane = pathlib.Path(ap.parse_args().dane)
    html_d, pdf_d, cache = dane / "html", dane / "pdf", dane / "eli_cache_brak"
    for d in (html_d, pdf_d, cache):
        d.mkdir(parents=True, exist_ok=True)
    wyniki = []
    zrodla = zrodla_tekstu()
    for akt in lista_aktow():
        _, rok, poz = akt.split("/")
        st = f"{rok}_{poz}"
        meta_p = cache / f"{st}.json"
        try:
            if meta_p.exists():
                meta = json.loads(meta_p.read_text(encoding="utf-8"))
            else:
                code, b = pobierz(f"{API}/{rok}/{poz}")
                meta = json.loads(b) if b else {}
                meta_p.write_text(json.dumps(meta, ensure_ascii=False), encoding="utf-8")
            texts = meta.get("texts") or []
            res = {"akt": akt, "pobrano": "nic", "przyczyna": ""}
            cel_h, cel_p = html_d / f"{st}.html", pdf_d / f"{st}.pdf"
            if cel_h.exists() and merytoryczny(cel_h.read_bytes()):
                res.update(pobrano="html", przyczyna="plik juz na dysku")
            elif cel_p.exists() and cel_p.read_bytes()[:4] == b"%PDF":
                res.update(pobrano="pdf", przyczyna="plik juz na dysku")
            else:
                code, h = pobierz(f"{API}/{rok}/{poz}/text.html")
                if merytoryczny(h):
                    cel_h.write_bytes(h)
                    res.update(pobrano="html", przyczyna="text.html z ELI API")
                else:
                    why = "pusty text.html" if not h else "text.html to zaslepka (patrz oryginal / w przygotowaniu)"
                    code, p = pobierz(f"{API}/{rok}/{poz}/text.pdf")
                    if p[:4] == b"%PDF":
                        cel_p.write_bytes(p)
                        res.update(pobrano="pdf", przyczyna=f"{why}; PDF z ELI API ({len(p)} B), do OCR")
                    else:
                        res["przyczyna"] = (f"{why}; text.pdf: HTTP {code}, nie PDF; texts={[t['fileName'] for t in texts]}"
                                            f"; status={meta.get('status')}")
        except Exception as e:
            res = {"akt": akt, "pobrano": "nic", "przyczyna": f"blad: {e}"}
        ocena_wyniku(res, st, akt, dane, zrodla)
        print(res, flush=True)
        wyniki.append(res)
    out = ROOT / "results" / "brak_tekstu.json"
    out.write_text(json.dumps(wyniki, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
    from collections import Counter
    print(Counter(r["pobrano"] for r in wyniki), Counter(r["wynik"] for r in wyniki))


if __name__ == "__main__":
    main()
