"""Znaleziska zdjete regula nie gina: kategoria "regula" i ocena pojedyncza (#126)."""
import json
import pathlib
import sys

import jsonschema

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import export_prawo  # noqa: E402
import gen_lean  # noqa: E402
import oceny  # noqa: E402

SCHEMAT = pathlib.Path(__file__).resolve().parents[2] / "schema" / "prawo"


def jedn(uid, rodzaj, tekst, **k):
    return {"id": uid, "rodzaj": rodzaj, "tekst": tekst, **k}


def odesl(z, art, tekst):
    return {"z": z, "art": art, "ust": None, "pkt": None, "lit": None, "tekst": tekst}


def akt():
    return {"jednostki": [jedn("arti_1", "art", "Przepis o organach."),
                          jedn("arti_2", "art", "Art. 2. (uchylony)", uchylona=True),
                          jedn("arti_3", "art", "Ustawa, o której mowa w art. 2, zachowuje moc."),
                          jedn("arti_4", "art", "Organ z art. 1 działa dalej.")],
            "odeslania": [odesl("arti_3", "2", "art. 2"), odesl("arti_4", "1", "art. 1")]}


def generuj(tmp_path, **k):
    html = tmp_path / "a.html"
    html.write_text("<html></html>", encoding="utf-8")
    return gen_lean.generuj_pelny(str(html), "DU/2000/1", "Ustawa", w=akt(), **k)


def test_odeslanie_zdjete_regula_wychodzi_a_lean_bez_zmian(tmp_path):
    regula = []
    wynik = generuj(tmp_path, regula_out=regula)
    assert wynik == generuj(tmp_path)
    assert wynik[4] == [] and "def deadFaults : List Ref := []" in wynik[0]
    assert [(x["rodzaj"], x["przepis"], x["cel"]) for x in regula] == [("odeslanie_do_uchylonego", "art. 3", "art. 2")]
    assert regula[0]["regula"].startswith("przepis końcowy")


def test_nieczynny_wyrok_tk_wychodzi_z_powodem_a_lean_bez_zmian(tmp_path):
    hw = {"adres": "art. 1", "wyrok": "DU/2001/5", "sygnatura": "K 1/01", "utrata_mocy": "2001-01-01", "cytat": "c"}
    pom = [{**hw, "pominiety": "zmieniony po wyroku"}, {**hw, "w_zakresie": True, "pominiety": "dawne brzmienie"}]
    regula = []
    wynik = generuj(tmp_path, regula_out=regula, held_pominiete=pom[:1])
    assert wynik[0] == generuj(tmp_path)[0]
    tk = [x for x in regula if "dopasowanie" in x]
    assert [(x["rodzaj"], x["przepis"], x["regula"]) for x in tk] == [
        ("uznany_niezgodny", "art. 1", "zmieniony po wyroku"), ("odeslanie_do_niezgodnego", "art. 4", "zmieniony po wyroku")]
    czynne = []
    generuj(tmp_path, held=[hw], held_out=czynne)  # cytat i przepis jak dla czynnego, wiec to samo id
    assert [(x["rodzaj"], x["przepis"], x["cytat"]) for x in tk] == [(x["rodzaj"], x["przepis"], x["cytat"]) for x in czynne]
    regula = []
    generuj(tmp_path, regula_out=regula, held_pominiete=pom[1:])
    assert [(x["rodzaj"], x["regula"]) for x in regula if "dopasowanie" in x] == [("niezgodny_w_zakresie", "dawne brzmienie")]


def u(przepis, kategoria="regula", rodzaj="odeslanie_do_uchylonego"):
    return {"eli": "DU/2000/1", "przepis": przepis, "rodzaj": rodzaj, "cytat": "c", "kategoria": kategoria, "link": "https://x/",
            "twierdzenie": ""}


def ocena(x, werdykt):
    return {"id": export_prawo.id_wniosku(x), "werdykt": werdykt, "powod": "bo tak"}


USTERKI = [u("art. 1"), u("art. 2"), u("art. 3"), u("art. 4", "prawo", "przeterminowany"), u("art. 5")]
OCENY = [ocena(USTERKI[0], "trafne"), ocena(USTERKI[1], "pozorne"), ocena(USTERKI[3], "pozorne")]


def test_eksport_regula_wygasle_i_schematy(tmp_path):
    wej, out = tmp_path / "results", tmp_path / "out"
    wej.mkdir()
    wyg = {"id": "w1", "eli": "DU/2000/1", "przepis": "arti_4", "cytat": "do dnia 1", "data_konca": None, "werdykt": "trafne",
           "powod": "minęło", "dowod": None}
    for nazwa, dane in (("faults", USTERKI), ("oceny_znalezisk", OCENY), ("wygasle", [wyg, {**wyg, "werdykt": "pozorne"}])):
        (wej / f"{nazwa}.json").write_text(json.dumps(dane), encoding="utf-8")
    export_prawo.eksportuj(wej, out, korzen=tmp_path)
    czytaj = lambda n: json.loads((out / f"{n}.json").read_text(encoding="utf-8"))
    for n in ("indeks", "wnioski", "wygasle"):
        jsonschema.validate(czytaj(n), json.loads((SCHEMAT / f"{n}.schema.json").read_text(encoding="utf-8")))
    wn = czytaj("wnioski")
    assert [(w["przepis"], w["kategoria"], w["werdykt"], w["uwaga"]) for w in wn["wnioski"]] == [("art. 1", "prawo", "trafne", "bo tak")]
    assert [w["przepis"] for w in wn["odrzucone"]] == ["art. 2"] and wn["usterkiZrodla"] == []
    st = czytaj("indeks")["statystyki"]
    assert (st["wnioski"], st["akty"], st["ukryteBezOceny"], st["wygasle"]) == (1, 1, 2, 1)
    assert [(w["przepisCzytelny"], w["uwaga"], w["link"]) for w in czytaj("wygasle")["wygasle"]] == [("art. 4", "minęło", "https://x/")]


def test_brak_wygasle_to_pusta_lista(tmp_path):
    export_prawo.eksportuj(tmp_path / "nic", tmp_path / "out")
    assert json.loads((tmp_path / "out" / "wygasle.json").read_text(encoding="utf-8"))["wygasle"] == []


def test_oceny_licza_regule_osobno():
    assert oceny.policz(USTERKI, OCENY, export_prawo.id_wniosku) == ({}, {"trafne": 1, "pozorne": 1, "bez oceny": 2})


def test_dwa_wyroki_w_zakresie_o_jednym_przepisie_nie_nadpisuja_sie(tmp_path):
    hw = {"adres": "art. 1", "sygnatura": "K 1/01", "utrata_mocy": "2001-01-01", "cytat": "c", "w_zakresie": True}
    czynne, regula = [], []
    generuj(tmp_path, held=[{**hw, "wyrok": "DU/2001/5"}, {**hw, "wyrok": "DU/2017/6"}, {**hw, "wyrok": "DU/2017/6"}], held_out=czynne,
            regula_out=regula, held_pominiete=[{**hw, "wyrok": w, "pominiety": "zmieniony po wyroku"} for w in ("DU/2017/6", "DU/2019/7")])
    assert [x["dopasowanie"]["wyrok"] for x in czynne] == ["DU/2001/5", "DU/2017/6"]
    assert [x["dopasowanie"]["wyrok"] for x in regula if "dopasowanie" in x] == ["DU/2019/7"]
