"""Nakladka nowel na teksty aktualne wszystkich ustaw z nakladka_potrzebna=true (Refs #70).

Uzycie: python tools/nakladka/uruchom.py [--limit N] [--akty DU/1999/1,...] [--na-sucho]
Wyjscie: results/nakladka.json (podsumowanie + akty), results/nakladka_do_przegladu.json (nieudane operacje),
data/tekst_aktualny/<akt>.baza.txt (oryginal) i nadpisany <akt>.txt WYLACZNIE dla aktow w pelni nalozonych.
Akt z choc jedna nieudana operacja: czy_aktualny=false, przyczyna "nakladka_czesciowa", plik .txt zostaje baza.
"""
import argparse
import hashlib
import json
import re
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import eli  # noqa: E402
import nakladka as N  # noqa: E402
import nowele_po_tj  # noqa: E402
import ocr_nowela  # noqa: E402
import polecenia as P  # noqa: E402
import wybor  # noqa: E402
import nakladka_reczna as NR  # noqa: E402
from jednostki import Tekst, normalizuj_html_tj  # noqa: E402
from pobierz import sciezka  # noqa: E402

ROOT = wybor.ROOT


def plik_tekstu(akt: str, d: Path | None = None) -> tuple[Path, Path]:
    _, r, p = akt.split("/")
    d = d or wybor.DANE / "tekst_aktualny"
    return d / f"{r}_{p}.txt", d / f"{r}_{p}.baza.txt"


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--akty", default="")
    ap.add_argument("--na-sucho", action="store_true", help="bez zapisu tekstow")
    ap.add_argument("--teksty", type=Path, default=wybor.DANE / "tekst_aktualny")
    a = ap.parse_args()
    nie = json.loads((ROOT / "results" / "tekst_aktualny_nieaktualne.json").read_text(encoding="utf-8"))
    k0 = wybor.krok0(nie, wybor.DANE)
    if a.akty:
        k0 = [x for x in k0 if x["akt"] in a.akty.split(",")]
    if a.limit:
        k0 = k0[:a.limit]
    listy = nowele_po_tj.wczytaj_listy()
    wyniki, przeglad = [], []
    for x in k0:
        akt = x["akt"]
        w = {"akt": akt, "nowele": [n["id"] for n in x["do_nalozenia"]], "nowele_przyszle": [n["id"] for n in x["przyszle"]],
             "operacje_ok": 0, "operacje_blad": 0}
        if x["odpada_krok0"]:
            w.update(czy_aktualny=True, przyczyna="nowela_jeszcze_nie_obowiazuje")
            wyniki.append(w)
            continue
        txt, baza = plik_tekstu(akt, a.teksty)
        zrodlo = baza if baza.is_file() else txt
        if not zrodlo.is_file():
            w.update(czy_aktualny=False, przyczyna="nakladka_czesciowa", operacje_blad=1)
            przeglad.append({"akt": akt, "powod": "brak_tekstu_bazowego"})
            wyniki.append(w)
            continue
        tekst = zrodlo.read_text(encoding="utf-8")
        orygin = tekst
        if x.get("zrodlo") == "html_tj":
            tekst = normalizuj_html_tj(tekst)
        T = Tekst(tekst)
        cel = P.cel_z_tytulu((listy.get(akt) or {}).get("title") or "")
        bledy = []
        if cel is None:
            bledy.append({"nowela": None, "powod": "brak_daty_tytulu_aktu"})
        else:
            for n in x["do_nalozenia"]:
                if n["wejscie"] > wybor.DZIS:  # przyszla nowela bez przeczytanego przepisu koncowego: silnik nalozylby ja w calosci
                    bledy.append({"nowela": n["id"], "powod": "nowela_przyszla"})
                    continue
                pth = sciezka(n["id"])
                wez = None
                if not pth:  # ELI nie ma HTML noweli: tekst z OCR PDF (bledy OCR konczy przeglad)
                    wez = ocr_nowela.wczytaj_artykuly(n["id"])
                    if wez is None:
                        bledy.append({"nowela": n["id"], "powod": "brak_tekstu_noweli"})
                        continue
                    w.setdefault("nowele_z_ocr", []).append(n["id"])
                try:
                    r = N.nakladaj(T, pth, cel, n["id"], wez)
                except Exception as e:  # nieoczekiwany ksztalt tekstu: nie zgadujemy
                    bledy.append({"nowela": n["id"], "powod": "wyjatek_parsera", "tekst": repr(e)[:200]})
                    continue
                w["operacje_ok"] += r["operacje_ok"]
                bledy += r["bledy"]
        reczny = None
        if NR.plik(akt).is_file():  # rozstrzygniecia czytane recznie maja pierwszenstwo: kazde z cytatem i drugim odczytem
            reczny, zle_r = NR.rozstrzygnij(akt, [n["id"] for n in x["do_nalozenia"]], orygin)
            bledy = zle_r
            w["dowod"] = "nakladka_reczna"
        w["operacje_blad"] = len(bledy)
        if bledy:
            w.update(czy_aktualny=False, przyczyna="nakladka_czesciowa", przyczyny_bledow=dict(Counter(b["powod"] for b in bledy)))
            przeglad += [{"akt": akt, **b} for b in bledy]
        else:
            w.update(czy_aktualny=True, przyczyna=None)
            wynik = reczny if reczny is not None else T.tekst()
            w["sha256"] = hashlib.sha256(wynik.encode("utf-8")).hexdigest()  # tekst_aktualny --po-nakladce sprawdza, ze ten tekst lezy na dysku
            if not a.na_sucho:
                if not baza.is_file():
                    baza.write_text(orygin, encoding="utf-8", newline="\n")
                txt.write_text(wynik, encoding="utf-8", newline="\n")
        wyniki.append(w)
    pod = {"akty_z_nakladka_potrzebna": len(wyniki),
           "odpadly_krok0_nowela_przyszla": sum(1 for w in wyniki if w["przyczyna"] == "nowela_jeszcze_nie_obowiazuje"),
           "w_pelni_nalozone": sum(1 for w in wyniki if w["czy_aktualny"] and w["przyczyna"] is None),
           "do_przegladu_nakladka_czesciowa": sum(1 for w in wyniki if w["przyczyna"] == "nakladka_czesciowa"),
           "przyczyny_bledow": dict(Counter(b["powod"] for b in przeglad).most_common())}
    out = ROOT / "results"
    dop = "_proba" if a.na_sucho else ""  # proba nie moze dac dowodu tekstom, ktorych nie zapisano
    (out / f"nakladka{dop}.json").write_text(json.dumps({"podsumowanie": pod, "akty": wyniki}, ensure_ascii=False, indent=1) + "\n",
                                       encoding="utf-8", newline="\n")
    (out / f"nakladka_do_przegladu{dop}.json").write_text(json.dumps(przeglad, ensure_ascii=False, indent=1) + "\n",
                                                    encoding="utf-8", newline="\n")
    print(json.dumps(pod, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
