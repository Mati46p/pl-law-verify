"""Czy tekst aktu to naprawde ten akt, a nie sasiednia pozycja Dziennika Ustaw (Refs #105).

DU/1992/85 mial w zbiorze zrodlowym tresc DU/1992/86. Dwa niezalezne dowody cudzej tresci:
  slowa - tekst ma malo wspolnych trojek slow z tekstem ogloszonym (data/html); sam ten znak maja tez ustawy wielokrotnie zmieniane,
  tytul - na poczatku tresci nie ma slow tytulu ELI (bez tytulu dopisanego przez zbior zrodlowy).
Cudza tresc = oba naraz. Bez tekstu ogloszonego do porownania rozstrzyga sam naglowek "USTAWA z dnia" o innym tytule.
Akty z tej listy maja byc w tekst_aktualny.CUDZA_TRESC (tekst z ELI zamiast ze zbioru).
Uzycie: python tools/zgodnosc_tytulu.py   -> results/zgodnosc_tytulu.json
"""
import html
import json
import os
import re
import sys
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import dowod_braku_zmiany as DB  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
DANE = Path(os.environ.get("LEAN_PL_LAW_DATA") or ROOT / "data")
PROG = 0.35
USTAWA_RE = re.compile(r"\bUSTAWA\s+z\s+dnia\s+(\d{1,2}\s+\w+\s+\d{4})")
SLOWO_RE = re.compile(r"[^\W\d_]{3,}")


def tresc(tekst: str) -> str:
    """Bez wiersza tytulowego dopisanego przez zbior LawCodex: tytul bywa dobry przy cudzej tresci."""
    tekst = html.unescape(tekst).lstrip()
    return tekst.partition("\n")[2] if tekst.startswith("# ") else tekst


def obcy_naglowek(tekst: str, tytul: str) -> str | None:
    m = USTAWA_RE.search(tresc(tekst)[:1500])
    data = re.search(r"z\s+dnia\s+(\d{1,2}\s+\w+\s+\d{4})", tytul)
    if not m or not data:
        return None
    a, b = (" ".join(x.lower().split()) for x in (m[1], data[1]))
    return None if a == b else m[1]


def ma_tytul(tekst: str, tytul: str) -> bool:
    """Czy na poczatku tresci stoi wiekszosc znaczacych slow tytulu (takze przy odstepach w srodku wyrazow)."""
    slowa = [r for r, w in DB.cechy(tytul, "")[1] if w not in DB.OGOLNE and len(w) > 3][:8]
    pocz = re.sub(r"[^a-z0-9]", "", DB.norm(tresc(tekst)[:600]))
    return not slowa or sum(r in pocz for r in slowa) >= 0.75 * len(slowa)


def wspolne(tekst: str, oryginal: str) -> float | None:
    """Udzial trojek slow krotszego z tekstow obecnych w drugim (nowele wydluzaja albo skracaja akt)."""
    def trojki(t):
        s = [x.lower() for x in SLOWO_RE.findall(t)]
        return set(zip(s, s[1:], s[2:]))
    a, b = trojki(tresc(tekst)), trojki(oryginal)
    return len(a & b) / min(len(a), len(b)) if min(len(a), len(b)) >= 20 else None


def jeden(eli: str) -> dict | None:
    n = eli[3:].replace("/", "_")
    p, h = DANE / "tekst_aktualny" / f"{n}.txt", DANE / "html" / f"{n}.html"
    if not p.is_file():
        return None
    t = p.read_text(encoding="utf-8", errors="replace")
    tytul = DB.meta(DANE, eli).get("title") or ""
    obcy = obcy_naglowek(t, tytul)
    w = wspolne(t, DB.z_html(h.read_text(encoding="utf-8", errors="replace"))) if h.is_file() else None
    tyt = ma_tytul(t, tytul)
    return {"akt": eli, "cudza": not tyt and (w < PROG if w is not None else bool(obcy)), "obcy_naglowek": obcy,
            "wspolne": None if w is None else round(w, 3), "tytul": tytul[:140], "poczatek": re.sub(r"\s+", " ", tresc(t))[:220]}


def main() -> int:
    akty = [x["akt"] for x in json.loads((ROOT / "results" / "pokrycie_6129.json").read_text(encoding="utf-8"))["akty"]]
    with ProcessPoolExecutor(4) as ex:
        wyn = [x for x in ex.map(jeden, akty, chunksize=40) if x]
    zle = sorted((x for x in wyn if x["cudza"]), key=lambda x: (x["wspolne"] is None, x["wspolne"]))
    out = {"sprawdzone": len(wyn), "bez_porownania": sum(x["wspolne"] is None for x in wyn), "cudza_tresc": zle}
    (ROOT / "results" / "zgodnosc_tytulu.json").write_text(json.dumps(out, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
    print(f"sprawdzone {len(wyn)}, bez porownania {out['bez_porownania']}, cudza tresc {len(zle)}")
    return 0  # ocenia bramka_danych (kryterium cudza_tresc)


if __name__ == "__main__":
    sys.exit(main())
