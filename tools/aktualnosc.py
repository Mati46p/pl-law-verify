"""Status aktualnosci tekstu ustawy: czy data/html to tekst jednolity (TJ), czy pierwotny.

Uzycie: python tools/aktualnosc.py [--dane KATALOG] [--na-dzien RRRR-MM-DD]   -> data/aktualnosc.json
Statusy:
  aktualny_tj          najnowszy TJ i brak zmian oglonoszonych po nim
  tj_nieaktualny       sa zmiany ogloszone po najnowszym TJ
  pierwotny_bez_zmian  brak aktow zmieniajacych (tekst pierwotny jest aktualny)
  pierwotny_zmieniony  akt zmieniany, brak TJ (tekst pierwotny jest nieaktualny)
Porzadek "po": kolejnosc ogloszenia w Dz.U., czyli (rok, pozycja). Daty z references to daty wejscia
w zycie, a `changeDate` to data edycji metadanych w ISAP, wiec do porownan sie nie nadaja.
Klucze references maja zepsute polskie znaki: dopasowanie po prefiksie.

Stan na dzien (#19): `na_dzien` (ISO RRRR-MM-DD) ogranicza wszystko do tego dnia:
  - t.j. = najnowszy obwieszczony <= dzien (data obwieszczenia z data/lists, `ogloszenia`: ELI -> data;
    t.j. bez znanej daty liczy sie tylko, gdy jego rok < rok dnia),
  - nowele po t.j. = akty zmieniajace z data wejscia w zycie <= dzien (brak daty w references = liczone),
  - akt obowiazuje na dzien: wejscie w zycie (entryIntoForce/validFrom) <= dzien i brak uchylenia
    (repealDate/expirationDate; dla aktow spoza data/acts data uchylenia z `Akty uchylone` aktow
    uchylajacych) <= dzien.
`na_dzien=None` = zachowanie dotychczasowe (bez filtra dat, wyniki identyczne jak przed #19; w szczegolnosci
nowele z przyszla data wejscia sa liczone). Daty wejscia i uchylenia pochodza z ISAP; brak znanej daty
uchylenia (akt uchylony, a jego uchylajacego nie ma w data/acts) = akt uznany za uchylony zawsze.
"""
import re
import argparse
import datetime
import json
import os
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
STAN_NA = "2026-12-19"  # dzien pobrania wykazow Dz.U. i metadanych, na ktory liczymy stan prawa (wspolny dla dowodu aktualnosci, nakladki i tekstow U)
PREFIKS_ZMIENIAJACE = "Akty zmieniaj"
PREFIKS_TJ = "Inf. o tek"
PREFIKSY_UCHYLENIA = ("Akty uchylone", "Akty uznane za uchylone")  # na akcie uchylajacym: cel + data wejscia uchylenia


def poprawna_data(tekst: str) -> str:
    """Argument --na-dzien: ISO RRRR-MM-DD albo blad argparse."""
    try:
        return datetime.date.fromisoformat(tekst).isoformat()
    except ValueError:
        raise argparse.ArgumentTypeError(f"oczekiwano RRRR-MM-DD, jest {tekst!r}")


def dodaj_flage(ap: argparse.ArgumentParser) -> None:
    ap.add_argument("--na-dzien", metavar="RRRR-MM-DD", type=poprawna_data,
                    help="stan prawa na dzien (bez flagi: bez filtra dat, jak dotad); data trafia do JSON")


def pozycja(eli: str) -> tuple[int, int]:
    _, rok, poz = eli.split("/")
    return int(rok), int(poz)


def wpisy(refs: dict, prefiks: str) -> list[str]:
    return [w["id"] for k, v in (refs or {}).items() if k.startswith(prefiks) for w in v if w.get("id")]


def daty_ogloszen(dane: pathlib.Path) -> dict[str, str]:
    """ELI -> announcementDate ze wszystkich data/lists (do wyboru t.j. na dzien)."""
    wynik = {}
    for f in sorted((dane / "lists").glob("DU_*.json")):
        for i in json.loads(f.read_text(encoding="utf-8")).get("items", []):
            if i.get("ELI") and i.get("announcementDate"):
                wynik[i["ELI"]] = i["announcementDate"]
    return wynik


def wejscia_zmian(meta: dict) -> dict[str, str | None]:
    """Akty zmieniajace -> data ich wejscia w zycie (None, gdy references jej nie podaje).
    Wspolne zrodlo dla aktualnosc.ocena i nowele_po_tj.wpis."""
    return {w["id"]: w.get("date") for k, v in (meta.get("references") or {}).items()
            if k.startswith(PREFIKS_ZMIENIAJACE) for w in v if w.get("id")}


_MIESIACE = "stycznia lutego marca kwietnia maja czerwca lipca sierpnia września października listopada grudnia".split()
_DATA_SLOWNIE = re.compile(rf"(\d{{1,2}})\s+({'|'.join(_MIESIACE)})\s+(\d{{4}})")


def daty_czesciowe(meta: dict | None) -> list[str]:
    """Daty wejscia w zycie czesci aktu z uwag ELI (`comments`): "1) art. 1 pkt 3-5 ... wchodza w zycie z dniem 27 kwietnia 2026 r.".
    ELI wpisuje tu tez daty wyznaczone komunikatem i terminy przesuniete pozniejsza ustawa."""
    return sorted({f"{r}-{_MIESIACE.index(m) + 1:02d}-{int(d):02d}" for d, m, r in _DATA_SLOWNIE.findall((meta or {}).get("comments") or "")})


def najnowszy_tj(meta: dict, na_dzien: str | None = None, ogloszenia: dict | None = None) -> str | None:
    """Najnowszy t.j.; z `na_dzien` tylko obwieszczone <= dzien (data z `ogloszenia`, zob. docstring modulu)."""
    tj = wpisy(meta.get("references"), PREFIKS_TJ)
    if na_dzien:
        ogl = ogloszenia or {}
        tj = [t for t in tj if (ogl[t] <= na_dzien if t in ogl else pozycja(t)[0] < int(na_dzien[:4]))]
    return max(tj, key=pozycja) if tj else None


def nowele_po(meta: dict, tj: str | None, na_dzien: str | None = None) -> list[str]:
    """Akty zmieniajace po t.j. (porzadek Dz.U.); bez t.j. wszystkie. Z `na_dzien` tylko z wejsciem <= dzien."""
    wej = wejscia_zmian(meta)
    return sorted((z for z in wej if (not tj or pozycja(z) > pozycja(tj))
                   and (not na_dzien or not wej[z] or wej[z] <= na_dzien)), key=pozycja)


def indeks_uchylen(akty) -> dict[str, str]:
    """ELI uchylonego aktu -> najwczesniejsza data wejscia uchylenia, z references aktow uchylajacych."""
    wynik: dict[str, str] = {}
    for m in akty:
        for k, v in (m.get("references") or {}).items():
            if k.startswith(PREFIKSY_UCHYLENIA):
                for w in v:
                    if w.get("id") and w.get("date") and w["date"] < wynik.get(w["id"], "9999"):
                        wynik[w["id"]] = w["date"]
    return wynik


def data_uchylenia(meta: dict, uchylenia: dict | None = None) -> str | None:
    """Najwczesniejsza znana data uchylenia/wygasniecia: wlasne repealDate/expirationDate albo z `uchylenia`."""
    daty = [d for d in (meta.get("repealDate"), meta.get("expirationDate"), (uchylenia or {}).get(meta.get("ELI")))
            if d]
    return min(daty) if daty else None


def obowiazuje_na_dzien(meta: dict, na_dzien: str, uchylenia: dict | None = None) -> bool | None:
    """Czy akt obowiazuje na dzien; None, gdy brak daty wejscia w zycie (nie wiadomo)."""
    wejscie = meta.get("entryIntoForce") or meta.get("validFrom")
    if not wejscie:
        return None
    if wejscie > na_dzien:
        return False
    uch = data_uchylenia(meta, uchylenia)
    return not (uch and uch <= na_dzien)


def ocena(meta: dict, tj: str | None = "auto", na_dzien: str | None = None, ogloszenia: dict | None = None,
          uchylenia: dict | None = None) -> dict:
    """tj="auto": najnowszy z references (na dzien: obwieszczony <= dzien); None: wymusza brak TJ (np. nie pobrano).
    Bez `na_dzien` wynik jak przed #19; z nim dochodza `na_dzien` i `obowiazuje_na_dzien`."""
    if tj == "auto":
        tj = najnowszy_tj(meta, na_dzien, ogloszenia)
    po = nowele_po(meta, tj, na_dzien)
    if tj:
        w = {"status": "tj_nieaktualny" if po else "aktualny_tj", "tj": tj, "zmiany_po_tj": po}
    else:
        w = {"status": "pierwotny_zmieniony" if po else "pierwotny_bez_zmian", "tj": None, "zmiany_po_tj": po}
    if na_dzien:
        w["na_dzien"] = na_dzien
        w["obowiazuje_na_dzien"] = obowiazuje_na_dzien(meta, na_dzien, uchylenia)
    return w


def wszystkie(dane: pathlib.Path, na_dzien: str | None = None) -> dict:
    metas = [(p, json.loads(p.read_text(encoding="utf-8"))) for p in sorted((dane / "acts").glob("*/*.json"))]
    ogl = daty_ogloszen(dane) if na_dzien else None
    uch = indeks_uchylen(m for _, m in metas) if na_dzien else None
    wynik = {}
    for p, m in metas:
        wynik[m.get("ELI") or f"DU/{p.parent.name}/{p.stem}"] = ocena(m, "auto", na_dzien, ogl, uch)
    return dict(sorted(wynik.items(), key=lambda kv: pozycja(kv[0])))


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dane", default=os.environ.get("LEAN_PL_LAW_DATA") or str(ROOT / "data"))
    dodaj_flage(ap)
    a = ap.parse_args()
    w = wszystkie(pathlib.Path(a.dane), a.na_dzien)
    out = ROOT / "data" / ("aktualnosc.json" if not a.na_dzien else f"aktualnosc_{a.na_dzien}.json")
    out.write_text(json.dumps(w, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
    from collections import Counter
    print(dict(Counter(v["status"] for v in w.values())), f"razem {len(w)}")


if __name__ == "__main__":
    main()
