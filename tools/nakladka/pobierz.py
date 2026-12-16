"""Teksty nowel (HTML ELI) dla nakladki: cache w LEAN_PL_LAW_DATA/nowele_html, uzupelnienie z eli.gov.pl (3 s/zapytanie)."""
import os
import sys
import time
import urllib.request
from pathlib import Path

DANE = Path(os.environ.get("LEAN_PL_LAW_DATA") or r"C:\Users\mati0\pl-law-verify\data")
KATALOGI = [DANE / "html", DANE / "nowele_html"]
CACHE = DANE / "nowele_html"


def sciezka(eli: str) -> Path | None:
    _, rok, poz = eli.split("/")
    for k in KATALOGI:
        p = k / f"{rok}_{poz}.html"
        if p.is_file() and p.stat().st_size > 0:
            return p
    return None


def pobierz(eli: str) -> Path | None:
    p = sciezka(eli)
    if p:
        return p
    _, rok, poz = eli.split("/")
    marker = CACHE / f"{rok}_{poz}.brak"
    if marker.exists():
        return None
    CACHE.mkdir(parents=True, exist_ok=True)
    url = f"https://eli.gov.pl/api/acts/DU/{rok}/{poz}/text.html"
    for proba in range(3):
        try:
            time.sleep(3)
            req = urllib.request.Request(url, headers={"User-Agent": "pl-law-verify/0.1"})
            with urllib.request.urlopen(req, timeout=120) as r:
                t = r.read()
            if b"Request Rejected" in t[:500]:
                raise RuntimeError("WAF")
            if not t:
                marker.write_text("pusty", encoding="utf-8")
                return None
            (CACHE / f"{rok}_{poz}.html").write_bytes(t)
            return CACHE / f"{rok}_{poz}.html"
        except urllib.error.HTTPError as e:
            if e.code == 404:
                marker.write_text("404", encoding="utf-8")
                return None
            time.sleep(30 * (proba + 1))
        except Exception as e:
            print("blad", eli, e, flush=True)
            time.sleep(60 * (proba + 1))
    return None


API = "https://api.sejm.gov.pl/eli/acts/DU"
PDF_U = DANE / "pdf_u"


def _get(url: str) -> tuple[int, bytes]:
    """GET z ponowieniami i backoffem; zwraca (kod, tresc), kod 0 = blad sieci."""
    for proba in range(4):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "pl-law-verify/0.1"})
            with urllib.request.urlopen(req, timeout=120) as r:
                return r.status, r.read()
        except urllib.error.HTTPError as e:
            if e.code in (404, 410):
                return e.code, b""
            time.sleep(2 * 2**proba)
        except Exception:
            time.sleep(2 * 2**proba)
    return 0, b""


def pobierz_api(klucz: str) -> str:
    """Nowela rok_poz z API ELI Sejmu: HTML do nowele_html, inaczej PDF do pdf_u.
    Zwraca: html | pdf | brak_w_eli | blad."""
    rok, poz = klucz.split("_")
    if sciezka(f"DU/{rok}/{poz}"):
        return "html"
    if (PDF_U / f"{klucz}.pdf").is_file() or (DANE / "pdf" / f"{klucz}.pdf").is_file():
        return "pdf"
    kod, meta = _get(f"{API}/{rok}/{poz}")
    if kod in (404, 410):
        return "brak_w_eli"
    if kod != 200:
        return "blad"
    import json
    m = json.loads(meta)
    for ma, rozsz, cel in ((m.get("textHTML"), "html", CACHE), (m.get("textPDF"), "pdf", PDF_U)):
        if not ma:
            continue
        kod, t = _get(f"{API}/{rok}/{poz}/text.{rozsz}")
        if kod == 200 and t and b"Request Rejected" not in t[:500]:
            cel.mkdir(parents=True, exist_ok=True)
            (cel / f"{klucz}.{rozsz}").write_bytes(t)
            return rozsz
        if kod == 0:
            return "blad"
    return "brak_w_eli"


def pobierz_liste(klucze: list[str], rownolegle: int = 4) -> dict[str, str]:
    from concurrent.futures import ThreadPoolExecutor
    with ThreadPoolExecutor(rownolegle) as ex:
        return dict(zip(klucze, ex.map(pobierz_api, klucze)))


if __name__ == "__main__":
    import json
    if len(sys.argv) > 2 and sys.argv[1] == "--lista":
        L = json.loads(Path(sys.argv[2]).read_text(encoding="utf-8"))
        W = pobierz_liste(L)
        from collections import Counter
        print(Counter(W.values()))
        Path(sys.argv[2]).with_name("pobranie_nowele_103.json").write_text(json.dumps(W, indent=1), encoding="utf-8")
        sys.exit()
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    from wybor import krok0, ROOT
    nie = json.loads((ROOT / "results" / "tekst_aktualny_nieaktualne.json").read_text(encoding="utf-8"))
    N = sorted({n["id"] for x in krok0(nie, ROOT / "data") for n in x["do_nalozenia"]})
    for i, z in enumerate(N):
        if not sciezka(z):
            pobierz(z)
    print("gotowe", sum(1 for z in N if sciezka(z)), "/", len(N))
