import json
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))
import wyroki_tk  # noqa: E402
import wyroki_zmiany as wz  # noqa: E402

USTAWA = "Ustawa z dnia 6 czerwca 1997 r. - Kodeks testowy"
ZMIENIAJACA = "Ustawa z dnia 1 marca 2000 r. o zmianie ustawy - Kodeks testowy"


def polecenie(uid, tekst, nowe=""):
    cytat = (f'<div class="cite-box"><div class="cite-body"><div data-template="xText" class="pro-text">{nowe}</div>'
             '</div></div>') if nowe else ""
    return (f'<div class="unit unit_pint" id="{uid}"><div class="unit-inner">'
            f'<div data-template="xText" class="pro-text">{tekst}</div>{cytat}</div></div>')


def nowela(*polecenia):
    return ('<div class="unit unit_arti" id="arti_1"><h3>Art. 1.</h3><div class="unit-inner">'
            '<div data-template="xText" class="pro-text">W ustawie z dnia 6 czerwca 1997 r. - Kodeks testowy '
            '(Dz. U. poz. 1) wprowadza się następujące zmiany:</div>' + "".join(polecenia) + "</div></div>")


def zapisz(dane, eli, meta, html=None):
    _, rok, poz = eli.split("/")
    (dane / "acts" / rok).mkdir(parents=True, exist_ok=True)
    (dane / "acts" / rok / f"{poz}.json").write_text(json.dumps(meta), encoding="utf-8")
    if html:
        (dane / "nowele_html").mkdir(exist_ok=True)
        (dane / "nowele_html" / f"{rok}_{poz}.html").write_text(html, encoding="utf-8")


def fixtura(tmp_path):
    zmieniajace = [{"id": "DU/2000/5", "date": "2000-05-01"}, {"id": "DU/2010/7", "date": "2010-05-01"}]
    zapisz(tmp_path, "DU/1997/1", {"title": USTAWA, "references": {"Akty zmieniające": zmieniajace}})
    zapisz(tmp_path, "DU/2000/5",
           {"title": ZMIENIAJACA, "announcementDate": "2000-03-10",
            "references": {"Akty zmienione": [{"id": "DU/1997/1"}]}},
           nowela(polecenie("arti_1-pint_1", "w art. 2 uchyla się ust. 3;"),
                  polecenie("arti_1-pint_2", "w art. 5 ust. 1 otrzymuje brzmienie:", "1. Nowe.")))
    zapisz(tmp_path, "DU/2010/7", {"title": ZMIENIAJACA, "announcementDate": "2010-03-10"},
           nowela(polecenie("arti_1-pint_1", "w art. 2 po ust. 1 dodaje się ust. 1a w brzmieniu:", "1a. Nowy."),
                  polecenie("arti_1-pint_2", "uchyla się art. 7.")))
    return wz.Zmiany(tmp_path, "2026-12-29")


def test_sciezka_adresu():
    assert wz.sciezka_adresu("art. 2 ust. 1 pkt 3 lit. a") == (("art", "2"), ("ust", "1"), ("pkt", "3"), ("lit", "a"))


def test_zmiana_tego_przepisu_nadrzednego_i_podrzednego(tmp_path):
    z = fixtura(tmp_path)
    a = wz.sciezka_adresu
    assert z.zmiana_po("DU/1997/1", a("art. 7 ust. 2"), "2005-01-01") == "DU/2010/7"  # uchylony caly artykul
    assert z.zmiana_po("DU/1997/1", a("art. 2"), "2005-01-01") == "DU/2010/7"  # dodana jednostka w przepisie
    assert z.zmiana_po("DU/1997/1", a("art. 2 ust. 1"), "2005-01-01") is None  # inny ust. tego artykulu
    assert z.zmiana_po("DU/1997/1", a("art. 2 ust. 3"), "1999-01-01") == "DU/2000/5"
    assert z.zmiana_po("DU/1997/1", a("art. 5 ust. 1"), "2005-01-01") is None  # zmiana sprzed wyroku


def test_przepis_zmieniajacy(tmp_path):
    z = fixtura(tmp_path)
    wpis = {"adres": "art. 1 pkt 1", "data_wyroku": "1999-01-01"}
    assert z.cele_zmieniajace("DU/2000/5", wz.sciezka_adresu("art. 1 pkt 1")) == [
        ("DU/1997/1", (("art", "2"), ("ust", "3")))]
    # wykonal sie raz, ale wadliwe brzmienie moze nadal stac w ustawie zmienianej: znika dopiero, gdy ta jednostka nie obowiazuje
    pozny = {**wpis, "data_wyroku": "2005-01-01"}
    assert z.powod("DU/2000/5", dict(pozny)) is None
    (tmp_path / "tekst_aktualny").mkdir(exist_ok=True)
    (tmp_path / "tekst_aktualny" / "1997_1.txt").write_text("### Art. 2.\n1. Raz.\n3. (utracił moc)\n### Art. 3. Inny.\n", encoding="utf-8")
    assert "wykonany" in z.powod("DU/2000/5", dict(pozny))
    held = {"DU/1997/1": [{"adres": "art. 7", "data_wyroku": "2005-01-01"},
                          {"adres": "art. 5 ust. 1", "data_wyroku": "2005-01-01"}]}
    n, _ = wz.oznacz(held, tmp_path, "2026-12-29")
    assert n == 1 and "DU/2010/7" in held["DU/1997/1"][0]["pominiety"] and "pominiety" not in held["DU/1997/1"][1]


def test_meta_z_listy_gdy_brak_aktu(tmp_path):
    (tmp_path / "lists").mkdir()
    (tmp_path / "lists" / "DU_1998.json").write_text(json.dumps({"items": [{"pos": 3, "title": USTAWA}]}), encoding="utf-8")
    assert wz.Zmiany(tmp_path, "2026-12-29").meta("DU/1998/3")["title"] == USTAWA


def test_wczytaj_held_filtruje_i_zmienna(tmp_path, monkeypatch):
    p = tmp_path / "inny.json"
    p.write_text(json.dumps({"held": {"DU/1/1": [{"adres": "art. 1"}, {"adres": "art. 2", "pominiety": "x"}],
                                      "DU/1/2": [{"adres": "art. 3", "pominiety": "x"}]}}), encoding="utf-8")
    monkeypatch.setenv("LEAN_PL_LAW_HELD", str(p))
    assert wyroki_tk.wczytaj_held(tmp_path) == {"DU/1/1": [{"adres": "art. 1"}]}
    assert len(wyroki_tk.wczytaj_held(tmp_path, wszystkie=True)) == 2


def test_wyrok_interpretacyjny_w_zakresie():
    assert wyroki_tk.zakres("Art. 146 § 1 ustawy rozumiany w ten sposób, że wyłącza skargę,")
    assert wyroki_tk.zakres("Art. 1 ustawy rozumiany jako zakaz,")
    assert not wyroki_tk.zakres("Art. 1 ustawy")


def test_przejsciowy_jednorazowy_tylko_z_wyrazna_oznaka(tmp_path):
    def art(n, tekst):
        return f'<div class="unit unit_arti" id="arti_{n}"><div data-template="xText" class="pro-text">{tekst}</div></div>'
    zapisz(tmp_path, "DU/2004/9", {"title": ZMIENIAJACA},
           art(4, "Za 2004 r. dodatek przysługuje.") + art(5, "Osoby uprawnione zachowują prawo."))
    z = wz.Zmiany(tmp_path, "2026-12-29")
    assert "jednorazowy" in z.powod("DU/2004/9", {"adres": "art. 4", "data_wyroku": "2006-01-01"})
    assert z.powod("DU/2004/9", {"adres": "art. 5", "data_wyroku": "2006-01-01"}) is None


def test_dawne_brzmienie_i_zmiana_rozdzialu(tmp_path):
    z = fixtura(tmp_path)
    assert "dawnego" in z.powod("DU/1997/1", {"adres": "art. 9", "data_wyroku": "2015-01-01", "dawne_brzmienie": True})
    assert "dawnego" in z.powod("DU/1997/1", {"adres": "art. 7", "data_wyroku": "2015-01-01",
                                             "brzmienie_z_dnia": "1998-01-01"})  # uchylony w 2010, przed wyrokiem
    op = {"typ": "zastap_strukture", "cel": (), "artykuly": [{"etykieta": "8"}]}
    assert wz.dotyka(op, (("art", "8"), ("ust", "1"))) and not wz.dotyka(op, (("art", "9"),))


def test_litera_ktora_utracila_moc(tmp_path):
    (tmp_path / "tekst_aktualny").mkdir()
    (tmp_path / "tekst_aktualny" / "1997_1.txt").write_text(
        "### Art. 1.\n3. Nie stosuje się:\n1) do:\na) posłów;\nb) (utraciła moc)\n### Art. 2.\nx", encoding="utf-8")
    z = fixtura(tmp_path)
    wpis = {"adres": "art. 1 ust. 3 pkt 1 lit. b", "data_wyroku": "2015-01-01"}
    assert "litera" in z.powod("DU/1997/1", wpis)
    assert z.powod("DU/1997/1", {**wpis, "adres": "art. 1 ust. 3 pkt 1 lit. a"}) is None
