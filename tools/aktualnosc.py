"""Status aktualnosci tekstu ustawy: czy data/html to tekst jednolity (TJ), czy pierwotny.

Uzycie: python tools/aktualnosc.py [--dane KATALOG]   -> data/aktualnosc.json
Statusy:
  aktualny_tj          najnowszy TJ i brak zmian oglonoszonych po nim
  tj_nieaktualny       sa zmiany ogloszone po najnowszym TJ
  pierwotny_bez_zmian  brak aktow zmieniajacych (tekst pierwotny jest aktualny)
  pierwotny_zmieniony  akt zmieniany, brak TJ (tekst pierwotny jest nieaktualny)
Porzadek "po": kolejnosc ogloszenia w Dz.U., czyli (rok, pozycja). Daty z references to daty wejscia
w zycie, a `changeDate` to data edycji metadanych w ISAP, wiec do porownan sie nie nadaja.
Klucze references maja zepsute polskie znaki: dopasowanie po prefiksie.
"""
import argparse
import json
import os
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
PREFIKS_ZMIENIAJACE = "Akty zmieniaj"
PREFIKS_TJ = "Inf. o tek"


def pozycja(eli: str) -> tuple[int, int]:
    _, rok, poz = eli.split("/")
    return int(rok), int(poz)


def wpisy(refs: dict, prefiks: str) -> list[str]:
    return [w["id"] for k, v in (refs or {}).items() if k.startswith(prefiks) for w in v if w.get("id")]


def najnowszy_tj(meta: dict) -> str | None:
    tj = wpisy(meta.get("references"), PREFIKS_TJ)
    return max(tj, key=pozycja) if tj else None


def ocena(meta: dict, tj: str | None = "auto") -> dict:
    """tj="auto": najnowszy z references; None: wymusza brak TJ (np. nie pobrano)."""
    if tj == "auto":
        tj = najnowszy_tj(meta)
    zm = sorted(set(wpisy(meta.get("references"), PREFIKS_ZMIENIAJACE)), key=pozycja)
    if tj:
        po = [z for z in zm if pozycja(z) > pozycja(tj)]
        return {"status": "tj_nieaktualny" if po else "aktualny_tj", "tj": tj, "zmiany_po_tj": po}
    return {"status": "pierwotny_zmieniony" if zm else "pierwotny_bez_zmian", "tj": None, "zmiany_po_tj": zm}


def wszystkie(dane: pathlib.Path) -> dict:
    wynik = {}
    for p in sorted((dane / "acts").glob("*/*.json")):
        m = json.loads(p.read_text(encoding="utf-8"))
        wynik[m.get("ELI") or f"DU/{p.parent.name}/{p.stem}"] = ocena(m)
    return dict(sorted(wynik.items(), key=lambda kv: pozycja(kv[0])))


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dane", default=os.environ.get("LEAN_PL_LAW_DATA") or str(ROOT / "data"))
    a = ap.parse_args()
    w = wszystkie(pathlib.Path(a.dane))
    out = ROOT / "data" / "aktualnosc.json"
    out.write_text(json.dumps(w, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
    from collections import Counter
    print(dict(Counter(v["status"] for v in w.values())), f"razem {len(w)}")


if __name__ == "__main__":
    main()
