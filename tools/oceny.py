"""Oceny pojedynczych znalezisk: jeden odczyt kontrolera na tekscie zrodlowym dla kazdego wpisu (Refs #123).

Uzycie: python tools/oceny.py          zlacza results/kontrola_*.json w results/oceny_znalezisk.json
        python tools/oceny.py --brak   wypisuje, ile widocznych znalezisk z results/faults.json nie ma oceny
Ocena: trafne (wada jest w prawie) | pozorne (fakt sie zgadza, to nie wada) | fałszywe (ustawa mowi co innego) | nierozstrzygnięte.
Eksport (export_prawo.py) dolacza ocene po id; "pozorne" i "fałszywe" schodza z listy glownej do `odrzucone`.
"""
import argparse
import json
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent.parent
WYNIKI = {"trafne", "pozorne", "fałszywe", "nierozstrzygnięte"}
ODRZUCONE = {"pozorne", "fałszywe"}


def zlacz(kontrole: list[dict]) -> list[dict]:
    """Kontrole od najstarszej do najnowszej; pozniejsza ocena tego samego id zastepuje wczesniejsza."""
    wynik: dict[str, dict] = {}
    for k in kontrole:
        for z in k["znaleziska"]:
            if z["werdykt"] not in WYNIKI:
                raise ValueError(f"nieznany werdykt: {z['werdykt']!r} ({z['eli']} {z['przepis']})")
            wynik[z["id"]] = {"id": z["id"], "eli": z["eli"], "przepis": z["przepis"], "rodzaj": z["rodzaj"], "werdykt": z["werdykt"],
                              "powod": z["powod"], "dowod": z.get("dowod"), "kontrola": k["plik"]}
    return sorted(wynik.values(), key=lambda z: (z["eli"], z["przepis"], z["rodzaj"], z["id"]))


class Rejestr:
    """Ocena wylacznie po id (skrot z eli, przepisu, rodzaju i cytatu). Zmieniony cytat = nowe znalezisko do oceny: w jednym przepisie bywa
    kilka odeslan, wiec dziedziczenie oceny po samym przepisie mogloby zdjac prawdziwa wade."""

    def __init__(self, oceny: list[dict]) -> None:
        self.po_id = {o["id"]: o for o in oceny}

    def ocena(self, uid: str) -> dict | None:
        return self.po_id.get(uid)


def wczytaj_kontrole(katalog: pathlib.Path) -> list[dict]:
    pliki = sorted(katalog.glob("kontrola_*.json"), key=lambda p: re.sub(r"^kontrola_\D*\d*_", "", p.stem))
    return [{**json.loads(p.read_text(encoding="utf-8")), "plik": p.name} for p in pliki]


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--wyniki", default=str(ROOT / "results"))
    ap.add_argument("--brak", action="store_true")
    a = ap.parse_args()
    kat = pathlib.Path(a.wyniki)
    if not a.brak:
        oceny = zlacz(wczytaj_kontrole(kat))
        (kat / "oceny_znalezisk.json").write_text(json.dumps(oceny, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
        print(f"ocen: {len(oceny)}")
    from export_prawo import id_wniosku
    oceny = json.loads((kat / "oceny_znalezisk.json").read_text(encoding="utf-8"))
    widoczne = [u for u in json.loads((kat / "faults.json").read_text(encoding="utf-8")) if u["kategoria"] in ("prawo", "niepewne")]
    r, licz = Rejestr(oceny), {}
    for uid, u in {id_wniosku(u): u for u in widoczne}.items():
        w = (r.ocena(uid) or {}).get("werdykt", "bez oceny")
        licz[w] = licz.get(w, 0) + 1
    print("widoczne:", licz)


if __name__ == "__main__":
    main()
