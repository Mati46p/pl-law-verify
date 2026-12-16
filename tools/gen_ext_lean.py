"""Generuje PlLaw/ExtActs/DU_RRRR_POZ.lean (odeslania zewnetrzne + status celow) i results/ext_faults.json.

Uzycie: python tools/gen_ext_lean.py [--dane KATALOG_DATA] [--na-dzien RRRR-MM-DD (tylko JSON, bez plikow Lean)]
Akty: samples/2024_1061.html (Kodeks cywilny) i data/html/*.html (katalog danych z --dane / ext_refs).

Dla kazdego aktu: `status` (tabela celow; cel nieznany = nieznany), `okRefs` (odeslania bez usterki),
`faults` (cel uchylony albo nieistniejacy) i jedno twierdzenie `ext_valid` (`extCheck`, sprawdzarka z PlLaw/Ext.lean,
jedno `decide +kernel`); `ext_ok_except_faults` i `ext_faults_broken` wynikaja z niego ogolnym lematem `extCheck_sound` (Refs #65). `src` = numer jednostki w kolejnosci tekstu (parse_act).
Odeslania bez ustalonego celu (dst = null) nie wchodza do Leana, zostaja w ext_refs.py.
"""
import argparse
import os
import json
import pathlib
import re
import sys
import tempfile

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import ext_refs  # noqa: E402
import rodziny  # noqa: E402
import zrodla_tekstu  # noqa: E402

KORZEN = pathlib.Path(__file__).resolve().parent.parent
LEAN_STATUS = {ext_refs.OBOWIAZUJACY: ".obowiazujacy", ext_refs.UCHYLONY: ".uchylony",
               ext_refs.NIE_ISTNIEJE: ".nieIstnieje"}
USTERKA = (ext_refs.UCHYLONY, ext_refs.NIE_ISTNIEJE)


def s(x: str) -> str:
    return '"' + x.replace("\\", "\\\\").replace('"', '\\"') + '"'


def szablon(eli: str, stat: dict[str, str], ok: list[tuple[int, str]], zle: list[tuple[int, str]]) -> str:
    """Plik Lean aktu z gotowych danych: `stat` (cel -> status ELI), odeslania bez usterek `ok` i usterki `zle`."""
    nazwa = eli.replace("/", "_")
    ref = lambda l: "[" + ", ".join(f"⟨{sn}, {s(d)}⟩" for sn, d in l) + "]"
    tab = "".join(f"  | {s(d)} => {LEAN_STATUS[st]}\n" for d, st in sorted(stat.items()) if st in LEAN_STATUS)
    return f"""import PlLaw.Ext

/-! {eli}: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.{nazwa}
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
{tab}  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := {ref(ok)}

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := {ref(zle)}

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.{nazwa}
"""


def generuj(eli: str, odesl: list[dict]) -> tuple[str, list[dict]]:
    nazwa = eli.replace("/", "_")
    z_celem = list(dict.fromkeys((r["src_nr"], r["dst"]) for r in odesl if r["dst"]))
    stat = {r["dst"]: r["status"] for r in odesl if r["dst"]}
    usterki = {(sn, d) for sn, d in z_celem if stat[d] in USTERKA}
    ok = [(sn, d) for sn, d in z_celem if (sn, d) not in usterki]
    zle = [(sn, d) for sn, d in z_celem if (sn, d) in usterki]
    return szablon(eli, stat, ok, zle), [{"nazwa": nazwa, "src_nr": sn, "dst": d} for sn, d in zle]


ODWROTNY_STATUS = {v: k for k, v in LEAN_STATUS.items()}


def czytaj_plik(tekst: str) -> tuple[str, dict[str, str], list[tuple[int, str]], list[tuple[int, str]]]:
    """Dane aktu z wygenerowanego pliku Lean (eli, tabela statusow, okRefs, faults): przebudowa szablonu bez ponownego parsowania HTML."""
    eli = re.search(r"^/-! (DU/\d+/\d+):", tekst, re.M).group(1)
    stat = {m.group(1): ODWROTNY_STATUS[m.group(2)] for m in re.finditer(r'^  \| "([^"]+)" => (\.\w+)$', tekst, re.M)}
    listy = {}
    for nazwa in ("okRefs", "faults"):
        m = re.search(rf"^def {nazwa} : List ExtRef := \[(.*)\]$", tekst, re.M)
        listy[nazwa] = [(int(a), b) for a, b in re.findall(r'⟨(\d+), "([^"]+)"⟩', m.group(1))]
    return eli, stat, listy["okRefs"], listy["faults"]


def przebuduj_szablon() -> int:
    """Przepisuje kazdy PlLaw/ExtActs/*.lean szablonem `szablon` z danymi z tego samego pliku (statusy, okRefs, faults bez zmian)."""
    n = 0
    for plik in sorted((KORZEN / "PlLaw" / "ExtActs").glob("DU_*.lean")):
        eli, stat, ok, zle = czytaj_plik(plik.read_text(encoding="utf-8"))
        plik.write_text(szablon(eli, stat, ok, zle), encoding="utf-8", newline="\n")
        n += 1
    return n


def parsuj_z_ocr(p: pathlib.Path, dane: pathlib.Path, tmp: pathlib.Path) -> dict:
    """Parsuje plik aktu; bez jednostek (pusty tekst, zaslepka ELI) zapasowo OCR skanu (jak build_all.py, #76)."""
    w = ext_refs.parse_act.parsuj(str(p))
    if not w["jednostki"]:
        zap = zrodla_tekstu.tekst_z_ocr_zapasowy(dane, p.stem, tmp)
        if zap:
            w2 = ext_refs.parse_act.parsuj(str(zap))
            if w2["jednostki"]:
                return w2
    return w


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dane")
    ap.add_argument("--samples", action="store_true", help="tylko samples/ (bez data/html), metadane z repo/data")
    ext_refs.aktualnosc.dodaj_flage(ap)
    ap.add_argument("--html", help="katalog z aktami HTML (domyslnie <dane>/html), np. gdy metadane sa z repo, a HTML-e z katalogu glownego")
    ap.add_argument("--istniejace", action="store_true", help="tylko akty, ktore juz maja plik w PlLaw/ExtActs (przebudowa szablonu bez zmiany zestawu)")
    ap.add_argument("--przebuduj-szablon", action="store_true", help="przepisz PlLaw/ExtActs/*.lean nowym szablonem z danymi z tych plikow (bez HTML i metadanych)")
    a = ap.parse_args()
    if a.przebuduj_szablon:
        print("przebudowano plikow:", przebuduj_szablon())
        return
    dane = a.dane or os.environ.get("LEAN_PL_LAW_DATA")
    if a.samples:
        dane = str(KORZEN / "data")
    meta = ext_refs.Metadane(dane, a.na_dzien)
    tmp_obj = tempfile.TemporaryDirectory(prefix="pl-law-ext-")
    tmp = pathlib.Path(tmp_obj.name)
    if a.samples:
        html = []
    elif a.html:  # jawny katalog HTML: tylko on (jak dawniej), bez wyboru zrodel
        html = sorted(pathlib.Path(a.html).glob("*.html"))
    else:  # to samo zrodlo tekstu co build_all.py (tekst aktualny > html_tj > html), Refs #82
        zrodla = zrodla_tekstu.zrodla_dla_ext(KORZEN, meta.kat, tmp)
        zrodla.pop("2024_1061", None)  # Kodeks cywilny idzie z samples
        html = [zrodla[k] for k in sorted(zrodla)]
    if a.istniejace:
        ist = {p.stem for p in (KORZEN / "PlLaw" / "ExtActs").glob("DU_*.lean")}
        html = [p for p in html if "DU_" + p.stem in ist]
    pliki = [KORZEN / "samples" / "2024_1061.html"] + html
    (KORZEN / "PlLaw" / "ExtActs").mkdir(parents=True, exist_ok=True)
    usterki, razem, bez_jednostek = [], 0, []
    for p in pliki:
        rok, poz = p.stem.split("_")
        eli = f"DU/{rok}/{poz}"
        w = parsuj_z_ocr(p, meta.kat, tmp)
        if not w["jednostki"]:  # jak build_all: akt bez jednostek nie dostaje modulu
            bez_jednostek.append(eli)
            continue
        odesl = ext_refs.z_wyniku(w, meta, eli)
        razem += len(odesl)
        tekst, zle = generuj(eli, odesl)
        if not a.na_dzien:  # stan na dzien to podglad w JSON; sledzonych plikow Lean nie nadpisujemy
            (KORZEN / "PlLaw" / "ExtActs" / f"DU_{rok}_{poz}.lean").write_text(tekst, encoding="utf-8", newline="\n")
        for z in zle:
            r = next(o for o in odesl if o["src_nr"] == z["src_nr"] and o["dst"] == z["dst"])
            usterki.append({"eli": eli, "przepis": r["src"], "cel": r["dst"], "status": r["status"],
                            "cytat": r["cytat"],
                            "twierdzenie": f"PlLaw.ExtActs.{z['nazwa']}.ext_faults_broken",
                            "rodzina": rodziny.rodzina_ext(r["status"])})
    # z --na-dzien wynik idzie do osobnego pliku (z uzyta data), kanoniczny ext_faults.json zostaje; pliki Lean
    # (PlLaw/ExtActs) nie sa wtedy zapisywane
    out = KORZEN / "results" / (f"ext_faults_{a.na_dzien}.json" if a.na_dzien else "ext_faults.json")
    out.parent.mkdir(exist_ok=True)
    out.write_text(json.dumps(usterki if not a.na_dzien else {"na_dzien": a.na_dzien, "usterki": usterki}, ensure_ascii=False, indent=1), encoding="utf-8", newline="\n")
    print("akty:", len(pliki), "odeslania zewn.:", razem, "usterki:", len(usterki), "bez jednostek (pominiete):", len(bez_jednostek))


if __name__ == "__main__":
    main()
