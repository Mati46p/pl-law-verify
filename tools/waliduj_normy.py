"""Walidacja norm: (1) cytaty, (2) zgodnosc dwoch niezaleznych lektur (Refs #41).

1) Kazdy cytat musi wystepowac doslownie (po normalizacji spacji) w tekscie artykulu wskazanego polem
   `przepis`. Norma bez takiego cytatu jest odrzucona (kod wyjscia 1). Tekst zrodlowy: dla pilotow poza KC
   migawka TJ z `samples/` (rejestr: tools/normy_kodeksy.py), dla pozostalych `--html` (KC, 2024_1061).
2) Druga lektura: dla kazdego kodeksu z rejestru losujemy N_PROBKA przepisow (seed staly) i typujemy je od zera,
   bez wgladu w pierwsze typowanie (tools/typowanie_<kod>_druga.py -> data/norms_druga/). `--zgodnosc` porownuje
   rodzaj normy (modalnosc) i podmiot, zapisuje results/normy_zgodnosc.json; z `--oznacz` normy niezgodne dostaja
   `pewnosc: "sporna"` w data/norms/ (z3_check i gen_norms_lean je pomijaja).

Uzycie:
  python tools/waliduj_normy.py [--normy plik_albo_katalog] [--html samples/2024_1061.html]
  python tools/waliduj_normy.py --losuj-druga            # data/norms_druga/<kod>_probka.json
  python tools/waliduj_normy.py --zgodnosc [--oznacz]    # results/normy_zgodnosc.json
"""
import argparse
import json
import os
import random
import re
import sys

KAT = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, KAT)
import extract_norms  # noqa: E402
import normy_kodeksy  # noqa: E402
import kandydaci as z3_check  # noqa: E402

KORZEN = os.path.dirname(KAT)


def spacje(t: str) -> str:
    return re.sub(r"\s+", " ", t).strip()


def artykul(przepis: str) -> str:
    return przepis.split(" §")[0].split(" pkt")[0].split(" lit.")[0]


def waliduj(normy: list[dict], teksty: dict[str, str]) -> list[tuple[str, str]]:
    """Lista (id normy, powod) dla odrzuconych norm."""
    odrzucone = []
    for n in normy:
        cytat = spacje(n.get("cytat", ""))
        art = artykul(n.get("przepis", ""))
        if not cytat:
            odrzucone.append((n["id"], "brak cytatu"))
        elif art not in teksty:
            odrzucone.append((n["id"], f"nie ma artykulu: {art}"))
        elif cytat not in teksty[art]:
            odrzucone.append((n["id"], f"cytat nie wystepuje w {art}: {cytat[:70]}"))
    return odrzucone


def html_dla_pliku(nazwa: str, domyslny: str, mapa: dict[str, str] | None = None) -> str:
    """Migawka TJ pilota poza KC albo `domyslny` (KC)."""
    mapa = normy_kodeksy.plik_do_html() if mapa is None else mapa
    return os.path.join(KORZEN, *mapa[nazwa].split("/")) if nazwa in mapa else domyslny


# --- druga lektura -----------------------------------------------------------------------------------------------

def jednostki_do_typowania(html: str) -> list[tuple[str, str]]:
    """(przepis, tresc) jednostek z wlasnym tekstem, bez uchylonych, w kolejnosci dokumentu."""
    wynik = []
    for p, t in extract_norms.jednostki_zakresu(html, 0, 10**6).items():
        c = extract_norms.tresc(t)
        if c and c != "(uchylony)":
            wynik.append((p, c))
    return wynik


def losuj_probke(jednostki: list[tuple[str, str]], n: int, seed: int) -> list[tuple[str, str]]:
    """n jednostek losowanych bez zwracania (random.Random(seed)), zwroconych w kolejnosci dokumentu."""
    rng = random.Random(seed)
    idx = sorted(rng.sample(range(len(jednostki)), min(n, len(jednostki))))
    return [jednostki[i] for i in idx]


def sciezka_probki(kod: str) -> str:
    return os.path.join(KORZEN, *normy_kodeksy.KATALOG_DRUGA.split("/"), f"{kod}_probka.json")


def zapisz_probki() -> None:
    os.makedirs(os.path.join(KORZEN, *normy_kodeksy.KATALOG_DRUGA.split("/")), exist_ok=True)
    for i, k in enumerate(normy_kodeksy.KODEKSY):
        m = normy_kodeksy.modul(k["modul"])
        jed = jednostki_do_typowania(os.path.join(KORZEN, *m.HTML.split("/")))
        pr = losuj_probke(jed, normy_kodeksy.N_PROBKA, normy_kodeksy.SEED + i)
        z3_check.zapisz(sciezka_probki(k["kod"]), [{"przepis": p, "tekst": t} for p, t in pr])
        print(f"{k['kod']}: populacja {len(jed)}, probka {len(pr)} (seed {normy_kodeksy.SEED + i})")


def porownaj(pierwsza: list[dict], druga: list[dict], probka: list[str]) -> dict:
    """Zgodnosc rodzaju (modalnosc) i podmiotu na przepisach z probki.
    Dopasowanie w obrebie przepisu: najpierw para (modalnosc, podmiot), potem sama modalnosc, potem sam podmiot.
    Status normy pierwszej: zgodna | rozny_podmiot | rozna_modalnosc | brak_w_drugiej."""
    wyniki, brak_w_pierwszej = [], []
    for p in probka:
        n1 = [n for n in pierwsza if n["przepis"] == p]
        n2 = [dict(n, _uzyta=False) for n in druga if n["przepis"] == p]
        status = {}
        for kryt, nazwa in (((lambda a, b: a["modalnosc"] == b["modalnosc"] and a["podmiot"] == b["podmiot"]), "zgodna"),
                            ((lambda a, b: a["modalnosc"] == b["modalnosc"]), "rozny_podmiot"),
                            ((lambda a, b: a["podmiot"] == b["podmiot"]), "rozna_modalnosc")):
            for a in n1:
                if a["id"] in status:
                    continue
                for b in n2:
                    if not b["_uzyta"] and kryt(a, b):
                        b["_uzyta"] = True
                        status[a["id"]] = (nazwa, b)
                        break
        for a in n1:
            st, b = status.get(a["id"], ("brak_w_drugiej", None))
            wyniki.append({"id": a["id"], "przepis": p, "status": st,
                           "pierwsza": {"modalnosc": a["modalnosc"], "podmiot": a["podmiot"], "czynnosc": a["czynnosc"]},
                           "druga": ({"modalnosc": b["modalnosc"], "podmiot": b["podmiot"], "czynnosc": b["czynnosc"]}
                                     if b else None)})
        for b in n2:
            if not b["_uzyta"]:
                brak_w_pierwszej.append({"przepis": p, "modalnosc": b["modalnosc"], "podmiot": b["podmiot"],
                                         "czynnosc": b["czynnosc"], "cytat": b["cytat"]})
    n = len(wyniki)
    licz = lambda *s: sum(1 for w in wyniki if w["status"] in s)
    pct = lambda x: round(100 * x / n, 1) if n else None
    przepisy_zgodne = sum(1 for p in probka
                          if all(w["status"] == "zgodna" for w in wyniki if w["przepis"] == p)
                          and not any(b["przepis"] == p for b in brak_w_pierwszej))
    return {"przepisow_w_probce": len(probka),
            "przepisow_z_normami": len({w["przepis"] for w in wyniki} | {b["przepis"] for b in brak_w_pierwszej}),
            "normy_pierwszej_w_probce": n, "normy_drugiej_w_probce": len(druga),
            "zgodne": licz("zgodna"), "odsetek_zgodnych": pct(licz("zgodna")),
            "zgodnosc_rodzaju_pct": pct(licz("zgodna", "rozny_podmiot")),
            "zgodnosc_podmiotu_pct": pct(licz("zgodna", "rozna_modalnosc")),
            "przepisy_w_pelni_zgodne": przepisy_zgodne,
            "sporne": [w["id"] for w in wyniki if w["status"] != "zgodna"],
            "niezgodnosci": [w for w in wyniki if w["status"] != "zgodna"],
            "pominiete_w_pierwszej": brak_w_pierwszej}


def zgodnosc(oznacz: bool) -> dict:
    wynik = {"seed": normy_kodeksy.SEED, "przepisow_na_kodeks": normy_kodeksy.N_PROBKA, "kodeksy": {}}
    for k in normy_kodeksy.KODEKSY:
        m1, m2 = normy_kodeksy.modul(k["modul"]), normy_kodeksy.modul_druga(k)
        if m2 is None:
            print(f"{k['kod']}: BRAK modulu drugiego czytania tools/{k['druga']}.py – pomijam zgodnosc (pierwsze typowanie bez drugiej lektury)")
            continue
        sp1 = os.path.join(KORZEN, "data", "norms", m1.PLIK)
        sp2 = os.path.join(KORZEN, *m2.KATALOG.split("/"), m2.PLIK)
        n1 = json.load(open(sp1, encoding="utf-8"))
        n2 = json.load(open(sp2, encoding="utf-8"))
        probka = [x["przepis"] for x in json.load(open(sciezka_probki(k["kod"]), encoding="utf-8"))]
        w = porownaj(n1, n2, probka)
        w["plik"] = m1.PLIK
        wynik["kodeksy"][k["kod"]] = w
        print(f"{k['kod']}: probka {w['przepisow_w_probce']} przepisow, normy 1/2: {w['normy_pierwszej_w_probce']}/"
              f"{w['normy_drugiej_w_probce']}, zgodne {w['zgodne']} ({w['odsetek_zgodnych']}%), "
              f"rodzaj {w['zgodnosc_rodzaju_pct']}%, podmiot {w['zgodnosc_podmiotu_pct']}%, sporne {len(w['sporne'])}")
        if oznacz:
            sporne = {x["id"]: x for x in w["niezgodnosci"]}
            for n in n1:
                if n["id"] in sporne:
                    x = sporne[n["id"]]
                    n["pewnosc"] = "sporna"
                    opis = f"druga lektura: {x['status']}" + (
                        f" ({x['druga']['modalnosc']}/{x['druga']['podmiot']})" if x["druga"] else "")
                    if opis not in n.get("uwagi", ""):
                        n["uwagi"] = (n.get("uwagi", "") + " [" + opis + "]").strip()
            with open(sp1, "w", encoding="utf-8") as f:
                json.dump(n1, f, ensure_ascii=False, indent=1)
                f.write("\n")
    z3_check.zapisz(os.path.join(KORZEN, "results", "normy_zgodnosc.json"), wynik)
    return wynik


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--normy", default=os.path.join(KORZEN, "data", "norms"))
    ap.add_argument("--html", default=os.path.join(KORZEN, "samples", "2024_1061.html"))
    ap.add_argument("--losuj-druga", action="store_true", help="wylosuj przepisy do drugiej lektury")
    ap.add_argument("--zgodnosc", action="store_true", help="porownaj pierwsze i drugie typowanie")
    ap.add_argument("--oznacz", action="store_true", help="z --zgodnosc: niezgodne normy dostaja pewnosc 'sporna'")
    a = ap.parse_args()
    if a.losuj_druga:
        zapisz_probki()
        return
    if a.zgodnosc:
        zgodnosc(a.oznacz)
        return
    mapa = normy_kodeksy.plik_do_html()
    cache: dict[str, dict[str, str]] = {}
    razem = 0
    odrzuconych = 0
    for p in z3_check.pliki_norm(a.normy):
        with open(p, encoding="utf-8") as f:
            normy = json.load(f)
        html = html_dla_pliku(os.path.basename(p), a.html, mapa)
        if html not in cache:
            cache[html] = extract_norms.teksty_artykulow(html)
        odr = waliduj(normy, cache[html])
        razem += len(normy)
        odrzuconych += len(odr)
        print(f"{os.path.basename(p)}: normy: {len(normy)}, odrzucone: {len(odr)}")
        for nid, powod in odr:
            print(f"  ODRZUCONA {nid}: {powod}")
    print(f"lacznie: normy: {razem}, odrzucone: {odrzuconych}")
    sys.exit(1 if odrzuconych else 0)


if __name__ == "__main__":
    main()
