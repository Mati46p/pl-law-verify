import json
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import export_prawo  # noqa: E402

SCHEMA = Path(__file__).resolve().parent.parent.parent / "schema" / "prawo"


def _zapis(p, obj):
    p.write_text(json.dumps(obj, ensure_ascii=False), encoding="utf-8")


def _schemat(nazwa):
    return json.loads((SCHEMA / f"{nazwa}.schema.json").read_text(encoding="utf-8"))


@pytest.fixture
def wejscie(tmp_path):
    w = tmp_path / "results"
    w.mkdir()
    ust = lambda eli, przepis, cytat: {"eli": eli, "przepis": przepis, "cytat": cytat, "link": "https://x/",
                                       "twierdzenie": "t", "kategoria": "prawo",
                                       "rodzaj": "odeslanie_do_nieistniejacej_jednostki"}
    _zapis(w / "faults.json", [ust("DU/2001/1382", "art. 2", "art. 30 ust. 5"),
                               ust("DU/1999/5", "art. 1", "art. 9")])
    _zapis(w / "werdykty_usterek.json", [
        {"stem": "2001_1382", "przepis": "art. 2", "odeslanie": "art. 30 ust. 5", "werdykt": "blad parsera",
         "typ": "obcy_akt_zmieniany", "uwaga": "u"}])
    _zapis(w / "graph.json", {"nodes": [{"id": "DU/2001/1382", "typ": "akt", "etykieta": "Ustawa X"},
                                        {"id": "DU/1999/5", "typ": "akt", "etykieta": "DU/1999/5"}],
                              "edges": [{"src": "DU/2001/1382", "dst": "DU/1999/5", "typ": "zmienia"}]})
    _zapis(w / "norm_candidates.json", [
        {"a": "kc-1", "b": "kc-2", "klasa": "pozorna_wyjatek", "czynnosc": "c", "podmiot": "strony",
         "modalnosci": ["uprawnienie", "zakaz"], "przepisy": ["art. 1", "art. 2"], "cytaty": ["x", "y"],
         "model": {"p": True, "q": False}}])
    d = tmp_path / "data" / "acts" / "2001"
    d.mkdir(parents=True)
    _zapis(d / "1382.json", {"ELI": "DU/2001/1382", "title": "Ustawa z dnia 1 stycznia 2001 r. - Kodeks cywilny."})
    k = tmp_path / "data" / "acts" / "1964"
    k.mkdir()
    _zapis(k / "93.json", {"ELI": "DU/1964/93", "title": "Ustawa z dnia 23 kwietnia 1964 r. - Kodeks cywilny."})
    return w


def _korzen(tmp_path):
    k = tmp_path / "repo"
    (k / "PlLaw" / "Acts").mkdir(parents=True)
    (k / "PlLaw" / "Acts" / "DU_2001_1382.lean").write_text("--", encoding="utf-8")
    return k


def test_eksport_i_schematy(wejscie, tmp_path):
    jsonschema = pytest.importorskip("jsonschema")
    out = tmp_path / "out"
    assert export_prawo.eksportuj(wejscie, out, korzen=_korzen(tmp_path))[:2] == (2, 2)
    for nazwa in ("indeks", "wnioski", "graf", "sprzecznosci"):
        jsonschema.validate(json.loads((out / f"{nazwa}.json").read_text(encoding="utf-8")), _schemat(nazwa))
    jsonschema.validate(json.loads((out / "akty_nazwy.json").read_text(encoding="utf-8")), _schemat("akty_nazwy"))
    pliki = sorted(out.glob("akt_*.json"))
    assert [p.name for p in pliki] == ["akt_DU_1999_5.json", "akt_DU_2001_1382.json"]
    for p in pliki:
        jsonschema.validate(json.loads(p.read_text(encoding="utf-8")), _schemat("akt"))
    akt = json.loads((out / "akt_DU_2001_1382.json").read_text(encoding="utf-8"))
    assert akt["tytul"] == "Ustawa X" and akt["wnioski"][0]["werdykt"] == "blad parsera"
    assert json.loads((out / "akt_DU_1999_5.json").read_text(encoding="utf-8"))["tytul"] is None


def test_id_stabilne(wejscie, tmp_path):
    a, b = tmp_path / "a", tmp_path / "b"
    export_prawo.eksportuj(wejscie, a)
    export_prawo.eksportuj(wejscie, b)
    assert (a / "wnioski.json").read_text(encoding="utf-8") == (b / "wnioski.json").read_text(encoding="utf-8")


def test_brak_wejscia(tmp_path):
    out = tmp_path / "out"
    assert export_prawo.eksportuj(tmp_path / "nic", out) == (0, 0, 0, 0)
    assert json.loads((out / "wnioski.json").read_text(encoding="utf-8"))["wnioski"] == []


def test_plik_lean(wejscie, tmp_path):
    out = tmp_path / "out"
    export_prawo.eksportuj(wejscie, out, korzen=_korzen(tmp_path))
    hash_c = json.loads((out / "indeks.json").read_text(encoding="utf-8"))["zrodlo"]["commit"]
    w = {x["eli"]: x for x in json.loads((out / "wnioski.json").read_text(encoding="utf-8"))["wnioski"]}
    if hash_c == "nieznany":
        assert w["DU/2001/1382"]["plik_lean"] is None
    else:
        assert w["DU/2001/1382"]["plik_lean"] == (
            f"https://github.com/Mati46p/pl-law-verify/blob/{hash_c}/PlLaw/Acts/DU_2001_1382.lean")
    assert w["DU/1999/5"]["plik_lean"] is None  # brak pliku .lean


def test_url_lean_z_commitem(tmp_path):
    k = _korzen(tmp_path)
    assert export_prawo.url_lean("DU/2001/1382", "abc", k).endswith("/blob/abc/PlLaw/Acts/DU_2001_1382.lean")
    assert export_prawo.url_lean("DU/1999/5", "abc", k) is None
    assert export_prawo.url_lean("../x", "abc", k) is None


def test_sprzecznosci_i_nazwy(wejscie, tmp_path):
    a, b = tmp_path / "a", tmp_path / "b"
    export_prawo.eksportuj(wejscie, a)
    export_prawo.eksportuj(wejscie, b)
    assert (a / "sprzecznosci.json").read_text(encoding="utf-8") == (b / "sprzecznosci.json").read_text(encoding="utf-8")
    plik = json.loads((a / "sprzecznosci.json").read_text(encoding="utf-8"))
    assert plik["sprzecznosci"] == []  # fixture ma tylko pare pozorna
    s = plik["pozorne"]
    assert len(s) == 1 and s[0]["eli"] == "DU/1964/93" and s[0]["model_z3"] == {"p": True, "q": False}
    assert json.loads((a / "indeks.json").read_text(encoding="utf-8"))["statystyki"]["pozorne"] == 1
    nazwy = {n["eli"]: n for n in json.loads((a / "akty_nazwy.json").read_text(encoding="utf-8"))}
    assert nazwy["DU/1964/93"]["skroty"] == ["KC"] and nazwy["DU/2001/1382"]["skroty"] == ["KC"]
    assert nazwy["DU/1999/5"]["skroty"] == []


def test_skroty():
    assert export_prawo.skroty_dla("Ustawa z dnia 6 czerwca 1997 r. - Kodeks karny.") == ["KK"]
    assert export_prawo.skroty_dla("Ustawa z dnia 10 września 1999 r. - Kodeks karny skarbowy.") == []
    assert export_prawo.skroty_dla("Ustawa z dnia 1 maja 2000 r. o zmianie ustawy - Kodeks pracy") == []


def test_przepis_czytelny():
    f = export_prawo.przepis_czytelny
    assert f("arti_3-lett_a") == "art. 3 lit. a"
    assert f("arti_477_9-para_2_1") == "art. 477^9 § 2^1"
    assert f("arti_2-para_1-pint_6") == "art. 2 § 1 pkt 6"
    assert f("arti_131_1a-para_1") == "art. 131^1a § 1"
    assert f("arti_5-pass_1") == "art. 5 ust. 1"
    assert f("arti_30-para_1-pint_1-lett_b-tire_1") == "art. 30 § 1 pkt 1 lit. b tiret 1"
    assert f("art. 9 ust. 2") == "art. 9 ust. 2"
    assert f("pass_3") is None and f("chpt_I-arti_5") is None and f("pint_(1") is None and f("") is None


def test_pozorne_poza_sprzecznosciami():
    kand = [{"a": "1", "b": "2", "klasa": "pozorna_wyjatek"}, {"a": "3", "b": "4", "klasa": "pozorna_lex_specialis"},
            {"a": "5", "b": "6", "klasa": "prawdziwa"}]
    s, p = export_prawo.zbuduj_sprzecznosci(kand)
    assert [x["a"] for x in s] == ["5"] and [x["a"] for x in p] == ["1", "3"]
    assert all(x["klasa"].startswith("pozorna_") for x in p)


def test_zrodlo_poza_wnioskami(tmp_path, wejscie):
    faults = json.loads((wejscie / "faults.json").read_text(encoding="utf-8"))
    faults.append({**faults[0], "przepis": "arti_3-lett_a", "kategoria": "zrodlo", "rodzaj": "akt_bez_jednostek",
                   "cytat": "x"})
    faults.append({**faults[0], "eli": "DU/2000/9", "przepis": "arti_1", "kategoria": "zrodlo", "cytat": "y"})
    faults.append({**faults[0], "przepis": "arti_4-para_1", "kategoria": "niepewne", "cytat": "z"})
    _zapis(wejscie / "faults.json", faults)
    out = tmp_path / "out"
    export_prawo.eksportuj(wejscie, out)
    wn = json.loads((out / "wnioski.json").read_text(encoding="utf-8"))
    assert {w["kategoria"] for w in wn["wnioski"]} == {"prawo", "niepewne"}
    assert len(wn["usterkiZrodla"]) == 2 and wn["usterkiZrodla"][0]["przepisCzytelny"] == "art. 3 lit. a"
    st = json.loads((out / "indeks.json").read_text(encoding="utf-8"))["statystyki"]
    assert st["wnioski"] == 3 and st["usterkiZrodla"] == 2 and st["pozorne"] == 1 and st["akty"] == 2
    assert st["sprzecznosci"] == 0
    assert not (out / "akt_DU_2000_9.json").exists()


def test_czysc_cytat():
    from gen_lean import czysc_cytat, wycinek
    t = ("słowo " * 30) + "[Strona 5 PDF jest skanem, tekst z OCR] koniec"
    assert "Strona" not in czysc_cytat(t) and "OCR" not in czysc_cytat(t)
    tekst = "aaaa bbbb cccc dddd " * 10 + "SRODEK " + "aaaa bbbb cccc dddd " * 10
    w = wycinek(tekst, "SRODEK")
    assert w.startswith("… ") and w.endswith(" …")
    assert all(s in ("aaaa", "bbbb", "cccc", "dddd", "SRODEK", "…") for s in w.split())
    assert czysc_cytat("krótki cytat") == "krótki cytat"


def test_eksport_nie_przycina_slow(wejscie, tmp_path):
    cyt = "Pierwsze slowo " + "srodek tekstu " * 12 + "ostatnie[Strona 2 PDF jest skanem, OCR]"
    faults = json.loads((wejscie / "faults.json").read_text(encoding="utf-8"))
    faults[0]["cytat"] = cyt
    _zapis(wejscie / "faults.json", faults)
    out = tmp_path / "out"
    export_prawo.eksportuj(wejscie, out)
    w = json.loads((out / "wnioski.json").read_text(encoding="utf-8"))["wnioski"]
    c = next(x["cytat"] for x in w if x["eli"] == "DU/2001/1382")
    assert len(cyt) >= 100 and c == cyt.split("[Strona")[0] and c.startswith("Pierwsze slowo") and "…" not in c


def test_zrodlo_wnioskow(tmp_path, wejscie):
    faults = json.loads((wejscie / "faults.json").read_text(encoding="utf-8"))
    faults.append({**faults[0], "przepis": "arti_7", "kategoria": "zrodlo", "rodzaj": "id_zdublowany",
                   "twierdzenie": "", "cytat": "dub"})
    faults.append({**faults[0], "przepis": "art. 8", "rodzaj": "odeslanie_do_uchylonego",
                   "twierdzenie": "PlLaw.Acts.DU_2001_1382.dead_faults", "cytat": "uch"})
    _zapis(wejscie / "faults.json", faults)
    wn, zr = export_prawo.zbuduj_wnioski(faults, [])
    assert {(w["rodzaj"], w["zrodlo"], w["twierdzenieLean"]) for w in wn} == {
        ("odeslanie_do_nieistniejacej_jednostki", "dowod_lean", "t"),
        ("odeslanie_do_uchylonego", "dowod_lean", "PlLaw.Acts.DU_2001_1382.dead_faults")}
    assert [(z["zrodlo"], z["twierdzenieLean"]) for z in zr] == [("mechaniczne", None)]
    # sprzecznosci: twierdzenie Lean tylko gdy istnieje w NormsKC.lean (k = pozycja kandydata od 1)
    kand = json.loads((wejscie / "norm_candidates.json").read_text(encoding="utf-8"))
    _, poz = export_prawo.zbuduj_sprzecznosci(kand, {"pozorny_1"})
    assert (poz[0]["zrodlo"], poz[0]["twierdzenieLean"]) == ("dowod_lean", "pozorny_1")
    _, poz = export_prawo.zbuduj_sprzecznosci(kand, set())
    assert (poz[0]["zrodlo"], poz[0]["twierdzenieLean"]) == ("mechaniczne", None)
    # modul umow: nazwa kwalifikowana przestrzenia nazw
    _, poz = export_prawo.zbuduj_sprzecznosci(kand, {"pozorny_1"}, przestrzen="PlLaw.UmowyKC")
    assert (poz[0]["zrodlo"], poz[0]["twierdzenieLean"]) == ("dowod_lean", "PlLaw.UmowyKC.pozorny_1")
    out = tmp_path / "out"
    export_prawo.eksportuj(wejscie, out)  # schematy (jsonschema, gdy dostepny) sprawdza test_eksport_i_schematy


def test_id_zdublowany_z_twierdzeniem_dup_k(wejscie):
    """id_zdublowany z `twierdzenie` (dup_k wyemitowane przez generator) = dowod_lean; bez niego: mechaniczne."""
    bazowa = json.loads((wejscie / "faults.json").read_text(encoding="utf-8"))[0]
    z_dowodem = {**bazowa, "przepis": "arti_7", "kategoria": "zrodlo", "rodzaj": "id_zdublowany",
                 "twierdzenie": "PlLaw.Acts.DU_2001_1382.dup_0", "cytat": "dub"}
    bez_dowodu = {**z_dowodem, "przepis": "arti_9", "twierdzenie": "", "cytat": "dub2"}
    _, zr = export_prawo.zbuduj_wnioski([z_dowodem, bez_dowodu], [])
    assert {z["przepis"]: (z["zrodlo"], z["twierdzenieLean"]) for z in zr} == {
        "arti_7": ("dowod_lean", "PlLaw.Acts.DU_2001_1382.dup_0"), "arti_9": ("mechaniczne", None)}


def test_dowod_lean_wymaga_twierdzenia_w_pliku(tmp_path):
    """Refleksja Lean (Refs #65): nazwa twierdzenia w faults.json bez `theorem` w pliku Lean = zrodlo mechaniczne."""
    (tmp_path / "PlLaw" / "Acts").mkdir(parents=True)
    (tmp_path / "PlLaw" / "Acts" / "DU_2001_1382.lean").write_text(
        "namespace PlLaw.Acts.DU_2001_1382" + chr(10) + "theorem faults_broken : True := trivial" + chr(10), encoding="utf-8")
    istnieje = export_prawo.twierdzenie_w_lean(tmp_path)
    u = {"rodzaj": "odeslanie_do_nieistniejacej_jednostki", "twierdzenie": "PlLaw.Acts.DU_2001_1382.faults_broken"}
    assert export_prawo.zrodlo_wniosku(u, istnieje) == ("dowod_lean", u["twierdzenie"])
    brak = {**u, "twierdzenie": "PlLaw.Acts.DU_2001_1382.dead_faults"}
    assert export_prawo.zrodlo_wniosku(brak, istnieje) == ("mechaniczne", None)
    nie_ma_pliku = {**u, "twierdzenie": "PlLaw.Acts.DU_1999_5.faults_broken"}
    assert export_prawo.zrodlo_wniosku(nie_ma_pliku, istnieje) == ("mechaniczne", None)
    assert export_prawo.zrodlo_wniosku(brak) == ("dowod_lean", brak["twierdzenie"])  # bez sprawdzarki: jak dotad


def test_przepis_czytelny_zalacznik():
    import export_prawo as e
    assert e.przepis_czytelny("zal_1-pint_1") == "zał. 1 pkt 1"
    assert e.przepis_czytelny("zal_2a-none_1-pint_3") == "zał. 2a pkt 3"
    assert e.przepis_czytelny("pint_1") is None


def test_skala_zbadane_ustawy(wejscie, tmp_path):
    """`zbadaneUstawy` = ustawy w mocy z modulem Lean; `ustawa` odroznia ustawe od innego aktu; bez wykazu pol nie ma."""
    jsonschema = pytest.importorskip("jsonschema")
    korzen = _korzen(tmp_path)
    export_prawo.eksportuj(wejscie, tmp_path / "bez", korzen=korzen)
    bez = json.loads((tmp_path / "bez" / "indeks.json").read_text(encoding="utf-8"))
    assert "zbadaneUstawy" not in bez["statystyki"] and all("ustawa" not in a for a in bez["akty"])
    # DU/2020/7 jest w mocy, ale bez modulu: nie liczy sie jako zbadana
    _zapis(wejscie / "eli_w_mocy.json", {"data": "2026-12-25", "items": [{"ELI": "DU/2001/1382"}, {"ELI": "DU/2020/7"}]})
    export_prawo.eksportuj(wejscie, tmp_path / "z", korzen=korzen)
    ind = json.loads((tmp_path / "z" / "indeks.json").read_text(encoding="utf-8"))
    assert ind["statystyki"]["zbadaneUstawy"] == 1
    assert {a["eli"]: a["ustawa"] for a in ind["akty"]} == {"DU/2001/1382": True, "DU/1999/5": False}
    jsonschema.validate(ind, _schemat("indeks"))
