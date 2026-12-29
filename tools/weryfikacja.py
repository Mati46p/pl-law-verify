"""Rejestr drugiego czytania: data/weryfikacja/*.jsonl (Refs #53, wzor: lean-us-law).

Wada ze zrodlem `odczyt` (heurystyka albo model) zostaje na glownej liscie eksportu tylko po potwierdzeniu
w drugim czytaniu. Wpis: {id_usterki, werdykt: potwierdzona|odrzucona|watpliwa, uzasadnienie, cytat, kto, data}.
Wiele wpisow dla jednego id: wygrywa ostatni (kolejnosc plikow po nazwie, wierszy w pliku).
`id_usterki` = `id` wniosku (export_prawo.id_wniosku) albo `id` sprzecznosci (export_prawo.id_sprzecznosci);
wpis historyczny (usterka znikla z biezacego parsowania) ma id `historyczna:<stem>|<przepis>|<odeslanie>`.

Uzycie: python tools/weryfikacja.py   (ladowanie istniejacych rozstrzygniecien z results/werdykty_*.json)
"""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

KORZEN = Path(__file__).resolve().parent.parent
KATALOG = KORZEN / "data" / "weryfikacja"
WERDYKTY = ("potwierdzona", "odrzucona", "watpliwa")


def wczytaj_rejestr(katalog=KATALOG):
    """{id_usterki: wpis}; brak katalogu = pusty rejestr. Wpis z nieznanym werdyktem to blad."""
    wynik = {}
    katalog = Path(katalog)
    if not katalog.is_dir():
        return wynik
    for p in sorted(katalog.glob("*.jsonl")):
        for nr, wiersz in enumerate(p.read_text(encoding="utf-8").splitlines(), 1):
            if not wiersz.strip():
                continue
            w = json.loads(wiersz)
            if w.get("werdykt") not in WERDYKTY or not w.get("id_usterki"):
                raise ValueError(f"{p.name}:{nr}: wpis rejestru bez id_usterki albo z werdyktem spoza {WERDYKTY}")
            wynik[w["id_usterki"]] = w
    return wynik


def filtruj_odczyt(wnioski, rejestr):
    """(zostaja, odrzucone): wniosek `zrodlo=odczyt` bez wpisu `potwierdzona` odpada z glownej listy;
    `watpliwa` w rejestrze = odpada, ale z polem `uwaga_przesiewu` w zwroconej liscie `odrzucone`.
    Wnioski `dowod_lean` i `mechaniczne` przechodza bez zmian."""
    zostaja, odrzucone = [], []
    for w in wnioski:
        if w.get("zrodlo") != "odczyt":
            zostaja.append(w)
            continue
        wpis = rejestr.get(w["id"])
        if wpis and wpis["werdykt"] == "potwierdzona":
            zostaja.append(w)
        else:
            odrzucone.append(w)
    return zostaja, odrzucone


def uwaga_przesiewu(wniosek, rejestr):
    """Tekst `uwaga_przesiewu` dla wniosku `watpliwa` (inaczej None)."""
    wpis = rejestr.get(wniosek["id"])
    if wpis and wpis["werdykt"] == "watpliwa":
        return wpis.get("uzasadnienie") or "druga lektura: watpliwa"
    return None


MAPA_USTEREK = {"usterka": "potwierdzona", "usterka pozorna": "odrzucona"}


def werdykt_z_usterek(w):
    """werdykt_usterek.json -> werdykt rejestru: usterka = potwierdzona; usterka pozorna i blad parsera
    (wykryta wada nie jest wada prawa) = odrzucona. Nieznane wartosci = ValueError (nie zgadujemy)."""
    surowy = str(w.get("werdykt", "")).strip()
    if surowy in MAPA_USTEREK:
        return MAPA_USTEREK[surowy]
    if surowy.startswith("b") and surowy.endswith("parsera"):  # "blad parsera" (z polskim znakiem)
        return "odrzucona"
    raise ValueError(f"nieznany werdykt w werdykty_usterek.json: {surowy!r}")


def zaladuj_istniejace(korzen=KORZEN, wyjscie=KATALOG, kto="odczyt (werdykty_usterek.json, werdykty_z3.json)", data="2026-12-11"):
    """Zamienia results/werdykty_usterek.json (120) i results/werdykty_z3.json (16) w rejestr; nic nie wymysla."""
    import export_prawo
    korzen, wyjscie = Path(korzen), Path(wyjscie)
    wyjscie.mkdir(parents=True, exist_ok=True)
    faults = [u for u in export_prawo.wczytaj(korzen / "results" / "faults.json", []) if u.get("kategoria") != "regula"]
    werdykty = export_prawo.wczytaj(korzen / "results" / "werdykty_usterek.json", [])
    idx = export_prawo.indeks_werdyktow(werdykty)
    id_wg_werdyktu = {}
    for u in faults:
        lista = idx.get((u.get("eli", ""), u.get("przepis", "")), [])
        for w in lista:  # werdykt dotyczy usterki, gdy jego odeslanie wystepuje w cytacie (jak wybierz_werdykt)
            if w.get("odeslanie") and w["odeslanie"] in u.get("cytat", "") and id(w) not in id_wg_werdyktu:
                id_wg_werdyktu[id(w)] = export_prawo.id_wniosku(u)
        w = export_prawo.wybierz_werdykt(lista, u.get("cytat", ""))
        if w is not None and id(w) not in id_wg_werdyktu:
            id_wg_werdyktu[id(w)] = export_prawo.id_wniosku(u)
    wpisy = []
    for w in werdykty:
        id_u = id_wg_werdyktu.get(id(w)) or f"historyczna:{w['stem']}|{w['przepis']}|{w.get('odeslanie', '')}"
        wpisy.append({"id_usterki": id_u, "werdykt": werdykt_z_usterek(w),
                      "uzasadnienie": w.get("uzasadnienie") or w.get("uwaga") or "", "cytat": w.get("cytat", ""),
                      "kto": kto, "data": data, "werdykt_zrodlowy": w["werdykt"]})
    z3 = export_prawo.wczytaj(korzen / "results" / "werdykty_z3.json", [])
    wpisy_z3 = []
    for w in z3:
        c = {"a": w["a"], "b": w["b"], "klasa": w["klasa_z3"], "czynnosc": w["czynnosc"]}
        wpisy_z3.append({"id_usterki": export_prawo.id_sprzecznosci(c),
                         "werdykt": "odrzucona" if w["werdykt"] == "pozorna" else "potwierdzona",
                         "uzasadnienie": w["uzasadnienie"], "cytat": "", "kto": kto, "data": data,
                         "werdykt_zrodlowy": w["werdykt"]})
    for nazwa, lista in (("werdykty_usterek.jsonl", wpisy), ("werdykty_z3.jsonl", wpisy_z3)):
        (wyjscie / nazwa).write_text("".join(json.dumps(x, ensure_ascii=False) + "\n" for x in lista),
                                     encoding="utf-8", newline="\n")
    return len(wpisy), len(wpisy_z3)


if __name__ == "__main__":
    a, b = zaladuj_istniejace()
    print(f"rejestr: werdykty_usterek.jsonl={a}, werdykty_z3.jsonl={b}")
