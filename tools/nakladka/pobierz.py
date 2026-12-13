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


if __name__ == "__main__":
    import json
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    from wybor import krok0, ROOT
    nie = json.loads((ROOT / "results" / "tekst_aktualny_nieaktualne.json").read_text(encoding="utf-8"))
    N = sorted({n["id"] for x in krok0(nie, ROOT / "data") for n in x["do_nalozenia"]})
    for i, z in enumerate(N):
        if not sciezka(z):
            pobierz(z)
    print("gotowe", sum(1 for z in N if sciezka(z)), "/", len(N))
