"""Dowod aktualnosci tekstu kazdej samodzielnej ustawy (Refs #70 #105, decyzja wlasciciela 2026-12-22).

Regula: kazda nowela z ELI, ktora weszla w zycie do dnia STAN_NA i jest ogloszona po bazie tekstu, musi miec dowod:
  naglowek_u    jest w adnotacji "Opracowano na podstawie" tekstu ujednoliconego Kancelarii Sejmu (results/naglowki_u.json),
  bez_zmiany    jej tresc nie wskazuje tej ustawy (results/dowod_braku_zmiany.json: powiazanie_bez_zmiany),
  orzeczenie_tk to orzeczenie TK, nie nowela (status przepisu prowadzi wyroki_tk.py),
  przyszla      ELI podaje date pozniejsza niz STAN_NA, a przepis koncowy noweli (data/wejscie_w_zycie.json, przeczytany i zacytowany)
                nie wprowadza zadnej zmiany tej ustawy wczesniej. ELI ma jedna date na nowele, wiec sama data nie wystarcza:
                DU/2026/1585 (2027-01-01) zmienila czesc przepisow juz z dniem ogloszenia.
Nowele ogloszone po pobraniu metadanych ustawy (data/nowele_odwrotne.json) wchodza od strony aktu zmieniajacego: `przyszla`, gdy data
glowna i wszystkie daty czesciowe z uwag ELI sa pozniejsze niz STAN_NA, inaczej tak samo jak pozostale.
Powiazania, ktorych ELI nie podaje, dopisuje DODATKOWE.
Baza tekstu to najnowszy t.j. z ELI, a bez niego tekst ogloszony. Ustawa bez takich nowel ma dowod `brak_nowel`.
Baza t.j. sama nie wystarcza (#120): obwieszczenie zostawia uchylenia i nowe brzmienia z pozniejsza data w przypisie, wiec po tej dacie
t.j. jest nieaktualny mimo braku nowych nowel. Dowodem jest wtedy tekst U na tej samej bazie (`naglowek_u`) albo wpis TJ_PRZECZYTANE.
`naglowek_u_zgodny`: tekst U opiera sie na tej samej bazie, wiec jest najlepszym tekstem takze pod nakladke brakujacych nowel.
Nowela bez dowodu = ustawa do nakladki (`do_nalozenia`), nigdy "aktualna na slowo".

Uzycie: python tools/dowod_aktualnosci.py [--dane KAT] [--stan-na RRRR-MM-DD] [--pary]
  --pary: policz brakujace pary (ustawa, nowela) przez dowod_braku_zmiany i dopisz je do results/dowod_braku_zmiany.json
Wyjscie: results/dowod_aktualnosci.json {podsumowanie, akty: [{akt, baza, dowod, nowele: {ELI: dowod}, do_nalozenia}]}.
"""
import argparse
import functools
import json
import os
import sys
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import aktualnosc  # noqa: E402
import dowod_braku_zmiany as DB  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
STATUSY_SAMODZIELNE = ("obowiązujący", "akt posiada tekst jednolity")
DODATKOWE = {"DU/1992/84": ["DU/1994/306"]}  # obwieszczenie o utracie mocy art. 7; w ELI powiazane tylko z DU/1992/231
# Swiezy t.j. bez tekstu w HTML, a PDF U opracowano jeszcze na poprzednim t.j. i dokladnie tych samych nowelach, ktore wymienia
# obwieszczenie. Kodeks wykroczen: tresc U i zalacznika do DU/2026/1372 porownana slowo po slowie 2026-12-22, roznia sie tylko
# adresy publikacyjne powolanych ustaw i odnosniki.
TJ_ROWNY_U = {"DU/1971/114": ("DU/2026/1372", {"DU/2025/734", "DU/2025/1676", "DU/2025/1814", "DU/2025/1818", "DU/2025/1872"})}
ODWROTNE = ROOT / "data" / "nowele_odwrotne.json"
TJ_PRZECZYTANE = ROOT / "data" / "tj_bez_odlozonych.json"  # {ustawa: {tj, uwaga}}: t.j. przeczytany, zadna odlozona zmiana juz nie obowiazuje
WEJSCIE = ROOT / "data" / "wejscie_w_zycie.json"
BEZ_ZMIANY = {"powiazanie_bez_zmiany": "bez_zmiany", "orzeczenie_tk": "orzeczenie_tk"}


def czytaj(p: Path):
    return json.loads(p.read_text(encoding="utf-8"))


def ocen_akt(meta: dict, akt: str, stan_na: str, naglowek: set[str], pary: dict[str, str], ogl: dict,
             wejscie: dict | None = None, odwrotne: dict | None = None, tj_przeczytany: str | None = None) -> dict:
    """Czysta funkcja: dowod dla kazdej noweli po bazie. `pary`: nowela -> wynik dowod_braku_zmiany; `wejscie`: nowela o pozniejszej
    dacie -> {"obowiazuje_dla": [ustawy zmienione juz teraz]}."""
    tj = aktualnosc.najnowszy_tj(meta, stan_na, ogl)
    wym = [z for z in aktualnosc.nowele_po(meta, tj, stan_na) if z != akt]
    # naglowek dotyczy tekstu opartego na tej samej bazie albo na nowszym t.j.; starsza baza = inny tekst
    baza_u = min(naglowek, key=aktualnosc.pozycja, default=None)
    zgodna = bool(naglowek) and (tj is None or tj in naglowek or aktualnosc.pozycja(baza_u) > aktualnosc.pozycja(tj))
    nowele = {}
    for z in wym:
        nowele[z] = "naglowek_u" if zgodna and z in naglowek else BEZ_ZMIANY.get(pary.get(z, ""))
    for z in DODATKOWE.get(akt, []):
        nowele.setdefault(z, BEZ_ZMIANY.get(pary.get(z, "")))
    for z in sorted(aktualnosc.wejscia_zmian(meta), key=aktualnosc.pozycja):
        if z in nowele or z == akt or z in wym or (tj and aktualnosc.pozycja(z) <= aktualnosc.pozycja(tj)):
            continue  # zostaja nowele po bazie z data ELI pozniejsza niz stan_na
        w = (wejscie or {}).get(z)
        nowele[z] = "naglowek_u" if zgodna and z in naglowek else "przyszla" if w and akt not in w["obowiazuje_dla"] else None
    for z, o in (odwrotne or {}).items():
        if akt not in o["zmienia"] or z in nowele or z == akt or o["ogloszona"] > stan_na:
            continue
        daty = [o["wejscie"], *aktualnosc.daty_czesciowe({"comments": o["uwagi"]})]
        w = (wejscie or {}).get(z)
        pozniej = all(d and d > stan_na for d in daty) or bool(w) and akt not in w["obowiazuje_dla"]
        nowele[z] = "naglowek_u" if zgodna and z in naglowek else "przyszla" if pozniej else BEZ_ZMIANY.get(pary.get(z, ""))
    odlozone = bool(tj) and not zgodna and tj_przeczytany != tj
    do = sorted((z for z, d in nowele.items() if d is None), key=aktualnosc.pozycja)
    uzyte = {d for d in nowele.values() if d and d != "przyszla"}
    if do or odlozone:
        dowod = None
    elif "naglowek_u" in uzyte or tj and zgodna:
        dowod = "naglowek_u"
    elif uzyte:
        dowod = "powiazanie_bez_zmiany"
    else:
        dowod = "brak_nowel"
    return {"akt": akt, "baza": tj or akt, "dowod": dowod, "naglowek_u_zgodny": zgodna, "nowele": nowele, "do_nalozenia": do,
            **({"odlozone_nieznane": True} if odlozone else {})}


@functools.lru_cache(maxsize=64)
def _teksty(dane: str, n: str):
    return DB.teksty(Path(dane), n)


def _para(x: tuple[str, str, str]) -> tuple[str, dict]:
    dane, akt, n = x
    return akt, DB.ocen_pare(Path(dane), DB.meta(Path(dane), akt), n, _teksty(dane, n))


def policz_pary(dane: Path, brak: list[tuple[str, str]], procesy: int = 3) -> list[tuple[str, dict]]:
    """Pary posortowane po noweli: tekst noweli czytany raz na proces."""
    zad = [(str(dane), a, n) for a, n in sorted(brak, key=lambda p: (p[1], p[0]))]
    with ProcessPoolExecutor(procesy) as ex:
        return list(ex.map(_para, zad, chunksize=8))


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--dane", type=Path, default=Path(os.environ.get("LEAN_PL_LAW_DATA") or ROOT / "data"))
    ap.add_argument("--stan-na", type=aktualnosc.poprawna_data, default=aktualnosc.STAN_NA)
    ap.add_argument("--pary", action="store_true")
    a = ap.parse_args()
    wyn = ROOT / "results"
    eli = [i["ELI"] for i in czytaj(wyn / "eli_w_mocy.json")["items"] if i["status"] in STATUSY_SAMODZIELNE]
    ogl = aktualnosc.daty_ogloszen(a.dane)
    nagl = {k: set(v["akty"]) for k, v in czytaj(wyn / "naglowki_u.json").items()}
    for e, (tj, z_czego) in TJ_ROWNY_U.items():
        if nagl.get(e) == z_czego:
            nagl[e] = z_czego | {tj}
    db = czytaj(wyn / "dowod_braku_zmiany.json")
    pary = {x["akt"]: {p["nowela"]: p["wynik"] for p in x["pary"]} for x in db["akty"]}
    wejscie = czytaj(WEJSCIE)
    odwrotne = czytaj(ODWROTNE)
    przeczytane = {e: x["tj"] for e, x in czytaj(TJ_PRZECZYTANE).items()} if TJ_PRZECZYTANE.is_file() else {}
    metas, bez_meta = {}, []
    for e in sorted(eli, key=aktualnosc.pozycja):
        _, r, p = e.split("/")
        f = a.dane / "acts" / r / f"{p}.json"
        if f.is_file():
            metas[e] = czytaj(f)
        else:
            bez_meta.append(e)

    def licz() -> list[dict]:
        return [ocen_akt(m, e, a.stan_na, nagl.get(e, set()), pary.get(e, {}), ogl, wejscie, odwrotne, przeczytane.get(e)) for e, m in metas.items()]
    akty = licz()
    if a.pary:
        brak = [(x["akt"], z) for x in akty for z in x["do_nalozenia"] if z not in pary.get(x["akt"], {})]
        print(f"pary do policzenia: {len(brak)}", flush=True)
        po_akcie = {x["akt"]: x for x in db["akty"]}
        for akt, p in policz_pary(a.dane, brak):
            w = po_akcie.setdefault(akt, {"akt": akt, "pary": []})
            w["pary"].append(p)
            w["pary"].sort(key=lambda q: aktualnosc.pozycja(q["nowela"]))
            w["wynik_aktu"] = DB.wynik_aktu(w["pary"])
            pary.setdefault(akt, {})[p["nowela"]] = p["wynik"]
        db["akty"] = sorted(po_akcie.values(), key=lambda x: aktualnosc.pozycja(x["akt"]))
        db["podsumowanie"] = {"akty": len(db["akty"]), "pary": sum(len(x["pary"]) for x in db["akty"]),
                              "wyniki_par": dict(Counter(p["wynik"] for x in db["akty"] for p in x["pary"])),
                              "wyniki_aktow": dict(Counter(x["wynik_aktu"] for x in db["akty"]))}
        (wyn / "dowod_braku_zmiany.json").write_text(json.dumps(db, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
        akty = licz()
    akty += [{"akt": e, "baza": None, "dowod": None, "naglowek_u_zgodny": False, "nowele": {}, "do_nalozenia": [],
              "powod": "brak_metadanych"} for e in bez_meta]
    akty.sort(key=lambda x: aktualnosc.pozycja(x["akt"]))
    pod = {"stan_na": a.stan_na, "ustawy": len(akty), "dowody": dict(Counter(x["dowod"] or "brak" for x in akty)),
           "nowele_bez_dowodu": sum(len(x["do_nalozenia"]) for x in akty)}
    (wyn / "dowod_aktualnosci.json").write_text(json.dumps({"podsumowanie": pod, "akty": akty}, ensure_ascii=False, indent=1) + "\n",
                                                encoding="utf-8", newline="\n")
    print(json.dumps(pod, ensure_ascii=False))


if __name__ == "__main__":
    main()
