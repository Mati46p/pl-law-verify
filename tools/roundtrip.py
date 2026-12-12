"""Bramka Roundtrip (T020, Refs #62): norma JSON -> zdanie PL -> porownanie z cytatem.

Uzycie: python tools/roundtrip.py [--wyjscie results/roundtrip.json] [--normy plik.json ...]
Renderer jest deterministyczny (bez modelu). Sprawdzenia mechaniczne:
  modalnosc    - marker w cytacie (moze / nie moze / obowiazany ...) zgodny z modalnoscia normy;
                 "niewazne" nie jest zakazem;
  ograniczenie - "wylacznie/tylko/jedynie/albo" w cytacie musi byc odzwierciedlone w normie;
  czynnosc     - rdzenie slow czynnosci musza wystepowac w cytacie (pokrycie).
Wynik per norma: ok albo rozjazd + powody.
"""
import argparse
import glob
import json
import os
import re
import sys
import unicodedata

KAT = os.path.dirname(os.path.abspath(__file__))
KORZEN = os.path.dirname(KAT)
PROG_ROZJAZDU = 0.25

SLOWA_MODALNOSCI = {
    "obowiazek": "jest obowiązany do",
    "zakaz": "nie może / ma zakaz",
    "uprawnienie": "może",
    "kompetencja": "jest władny (kompetencja do)",
    "definicja": "(reguła określająca)",
}
STOP = {"z", "w", "po", "na", "i", "od", "do", "za", "przez", "wobec", "jako", "dla", "art", "par", "ust",
        "o", "u", "przy", "oraz", "lub", "przed", "pod", "ze", "wg", "co", "nie", "to", "a"}
OGRANICZENIA = ("wylacznie", "tylko", "jedynie", "albo")


def plain(s: str) -> str:
    s = s.replace("ł", "l").replace("Ł", "L")
    s = unicodedata.normalize("NFD", s)
    return "".join(c for c in s if unicodedata.category(c) != "Mn").lower()


def slowa(s: str) -> list[str]:
    return re.findall(r"[a-z0-9]+", plain(s))


def tekst_czynnosci(czynnosc: str) -> str:
    return czynnosc.replace("_", " ")


def renderuj(n: dict) -> str:
    """Norma -> zdanie PL: podmiot, modalnosc, czynnosc, warunki, wyjatki."""
    podmiot = n["podmiot"]
    if podmiot.startswith("inny:"):
        podmiot = podmiot[5:].replace("_", " ")
    zd = f"{podmiot} {SLOWA_MODALNOSCI[n['modalnosc']]} {tekst_czynnosci(n['czynnosc'])}"
    if n["warunki"]:
        zd += ", jeżeli: " + "; ".join(w.replace("_", " ") for w in n["warunki"])
    if n["wyjatki_od"]:
        zd += ", chyba że zachodzi wyjątek określony w " + ", ".join(n["wyjatki_od"])
    return zd + "."


RE_ZAKAZ = re.compile(r"\bnie (?:moze|wolno|moga|powinien|powinna|powinno|powinni)\b|\bzakazuj\w*|\bzakazan\w*|"
                      r"\bniedopuszczaln\w*|\bniezbywaln\w*|\bniepodzieln\w*|\bzabronion\w*")
RE_UPRAWNIENIE = re.compile(r"\b(?:moze|moga|upowazni\w*|uprawnion\w*|ma prawo|maja prawo|przysluguje|przysluguja)\b")
RE_OBOWIAZEK = re.compile(r"\b(?:obowiazan\w*|obowiazk\w*|powinien|powinna|powinno|powinni|zobowiazuj\w*|"
                          r"zobowiazan\w*|musi|musza|ponosi|ponosza)\b")
RE_NIEWAZNE = re.compile(r"\b(?:niewazn\w*|bezskuteczn\w*)\b")


def modalnosci_z_cytatu(cytat: str) -> set[str]:
    p = plain(cytat)
    oczek = set()
    if RE_ZAKAZ.search(p):
        oczek.add("zakaz")
    reszta = RE_ZAKAZ.sub(" ", p)
    if RE_UPRAWNIENIE.search(reszta):
        oczek.add("uprawnienie")
    if RE_OBOWIAZEK.search(reszta):
        oczek.add("obowiazek")
    return oczek


def sprawdz_modalnosc(n: dict) -> list[str]:
    powody = []
    m, cyt = n["modalnosc"], n["cytat"]
    oczek = modalnosci_z_cytatu(cyt)
    ekw = {m} | ({"uprawnienie"} if m == "kompetencja" else set())
    if m in ("obowiazek", "zakaz", "uprawnienie", "kompetencja") and oczek and not (oczek & ekw):
        powody.append(f"modalnosc: norma={m}, marker w cytacie wskazuje {'/'.join(sorted(oczek))}")
    if m == "zakaz" and RE_NIEWAZNE.search(plain(cyt)) and "zakaz" not in oczek:
        powody.append("modalnosc: niewaznosc w cytacie zapisana jako zakaz (niewaznosc to nie zakaz)")
    return powody


def sprawdz_ograniczenia(n: dict) -> list[str]:
    cyt = set(slowa(n["cytat"]))
    renderowane = set(slowa(renderuj(n) + " " + n["uwagi"]))
    return [f"ograniczenie: '{s}' w cytacie, brak w normie" for s in OGRANICZENIA
            if s in cyt and s not in renderowane]


def rdzen(s: str) -> str:
    return s if len(s) <= 4 else s[:5]


def pokrycie_czynnosci(n: dict) -> tuple[float, list[str]]:
    tok = [t for t in slowa(tekst_czynnosci(n["czynnosc"])) if t not in STOP and not t.isdigit() and len(t) > 1]
    if not tok:
        return 1.0, []
    cyt = slowa(n["cytat"])
    brak = [t for t in tok if not any(c.startswith(rdzen(t)) or (len(c) > 3 and t.startswith(rdzen(c)))
                                      for c in cyt)]
    return (len(tok) - len(brak)) / len(tok), brak


def sprawdz_czynnosc(n: dict) -> list[str]:
    pokr, brak = pokrycie_czynnosci(n)
    prog = 0.0 if n["modalnosc"] == "definicja" else 1 / 3
    if pokr <= prog and brak:
        return [f"czynnosc: pokrycie {pokr:.2f}, brak w cytacie: {', '.join(brak)}"]
    return []


def sprawdz(n: dict) -> dict:
    powody = sprawdz_modalnosc(n) + sprawdz_ograniczenia(n) + sprawdz_czynnosc(n)
    return {"id": n["id"], "przepis": n["przepis"], "zdanie": renderuj(n),
            "wynik": "rozjazd" if powody else "ok", "powody": powody}


def pliki_norm() -> list[str]:
    return sorted(f for f in glob.glob(os.path.join(KORZEN, "data", "norms", "*.json"))
                  if not re.search(r"slownik|szkic", os.path.basename(f)))


def wczytaj(sciezka: str) -> list[dict]:
    with open(sciezka, encoding="utf-8") as f:
        return json.load(f)


def raport(sciezki: list[str]) -> dict:
    wyniki, per_plik = [], {}
    for s in sciezki:
        nazwa = os.path.basename(s)
        r = [dict(sprawdz(n), plik=nazwa) for n in wczytaj(s)]
        per_plik[nazwa] = {"norm": len(r), "rozjazdow": sum(x["wynik"] == "rozjazd" for x in r)}
        wyniki += r
    roz = sum(x["wynik"] == "rozjazd" for x in wyniki)
    odsetek = roz / len(wyniki) if wyniki else 0.0
    powody: dict[str, int] = {}
    for x in wyniki:
        for p in x["powody"]:
            k = p.split(":")[0]
            powody[k] = powody.get(k, 0) + 1
    return {"norm": len(wyniki), "ok": len(wyniki) - roz, "rozjazdow": roz,
            "odsetek_rozjazdow": round(odsetek, 4), "prog": PROG_ROZJAZDU,
            "powyzej_progu": odsetek > PROG_ROZJAZDU, "powody_wg_rodzaju": powody,
            "per_plik": per_plik, "normy": wyniki}


def main(argv=None) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--wyjscie", default=os.path.join(KORZEN, "results", "roundtrip.json"))
    ap.add_argument("--normy", nargs="*")
    a = ap.parse_args(argv)
    r = raport(a.normy or pliki_norm())
    os.makedirs(os.path.dirname(a.wyjscie), exist_ok=True)
    with open(a.wyjscie, "w", encoding="utf-8", newline="\n") as f:
        json.dump(r, f, ensure_ascii=False, indent=1)
        f.write("\n")
    print(f"norm={r['norm']} rozjazdow={r['rozjazdow']} ({r['odsetek_rozjazdow']:.1%}) powody={r['powody_wg_rodzaju']}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
