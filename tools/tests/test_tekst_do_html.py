import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
from tekst_do_html import konwertuj  # noqa: E402


def test_paragraf_kodeksu_jest_ustepem():
    h = konwertuj("Art. 166.\n\n§ 1. Kto coś robi.\n\n§ 2. Kto robi więcej.\n")
    assert 'id="arti_166-para_1"' in h and 'id="arti_166-para_2"' in h
    assert "§ 2. Kto robi więcej." in h


def test_paragraf_w_wierszu_artykulu():
    h = konwertuj("**Art. 64.** § 1. Pierwszy.\n\n§ 2. Drugi.\n")
    assert 'id="arti_64-para_1"' in h and 'id="arti_64-para_2"' in h


# --- przypisy i indeksy gorne (Refs #73): fragmenty z data/tekst_aktualny ---
def _ids(h):
    import re
    return set(re.findall(r'id="([^"]+)"', h))


def test_naglowek_artykulu_ze_znacznikiem_przypisu():
    h = konwertuj("## Art. 8a[^5].\n\n1. Treść.\n\n## Art. 3[^4].\n\nTreść.\n")
    assert {"arti_8a", "arti_8a-para_1", "arti_3"} <= _ids(h)
    assert "[^" not in h


def test_naglowek_artykulu_z_indeksem_gornym_i_przypisem():
    h = konwertuj("## Art. 3<sup>1</sup>[^4].\n\n1\. Związki zawodowe.\n\n**Art. 4<sup>1</sup>.** Z uprawnienia.\n")
    assert {"arti_3_1", "arti_3_1-para_1", "arti_4_1"} <= _ids(h)


def test_indeks_gorny_zapisany_jako_encje():
    h = konwertuj("### Art. 12&lt;sup&gt;1&lt;/sup&gt;[^8].\n\n4&lt;sup&gt;1&lt;/sup&gt;) o wydanie.\n")
    assert 'id="arti_12_1"' in h and 'id="arti_12_1-pint_4_1"' in h


def test_indeks_gorny_w_tresci_jest_daszkiem():
    h = konwertuj("Art. 5.\n\n1. Stosuje się art. 43<sup>1</sup> ustawy.\n")
    assert "art. 43^1 ustawy" in h and "sup" not in h


def test_ustep_ze_znacznikiem_przypisu_sklejonym_z_numerem():
    h = konwertuj("#### Art. 32a.\n\n1.26) Jeżeli badania.\n\n2.27) Do badań.\n")
    assert {"arti_32a-para_1", "arti_32a-para_2"} <= _ids(h)
    assert "26)" not in h


def test_punkt_ze_znacznikiem_przypisu_sklejonym_z_numerem():
    h = konwertuj("Art. 4.\n\n1. W rozumieniu ustawy:\n\n30)7) ustawie o funduszach – oznacza to ustawę;\n\n10)11) fundusze otwarte;\n")
    assert {"arti_4-para_1-pint_30", "arti_4-para_1-pint_10"} <= _ids(h)
    assert "pint_7" not in h and "pint_11" not in h


def test_prefiks_przypisu_przed_ustepem():
    h = konwertuj("Art. 6.\n\n29\) 1. Nauczycielowi wydaje się legitymację.\n\n87\) 2. Do dnia 31 sierpnia.\n")
    assert {"arti_6-para_1", "arti_6-para_2"} <= _ids(h)
    assert "pint_29" not in h


def test_ustep_w_wierszu_artykulu():
    h = konwertuj("**Art. 93b.** 1\. W związku z przetwarzaniem.\n\n2\. Drugi.\n")
    assert {"arti_93b-para_1", "arti_93b-para_2"} <= _ids(h)


def test_ustep_z_indeksem_gornym():
    h = konwertuj("Art. 5.\n\n1<sup>1</sup>. Dla gruntu oddanego.\n")
    assert 'id="arti_5-para_1_1"' in h


def test_definicje_przypisow_nie_sa_trescia():
    h = konwertuj("Art. 1.\n\nTreść.\n\n[^1]: W brzmieniu ustalonym przez art. 9 pkt 1 ustawy.\n")
    assert "art. 9" not in h


def test_znacznik_przypisu_w_tresci_znika():
    h = konwertuj("Art. 2.\n\nOpłata za usunięcie - 440 [^160] zł; dalej.[^42] Opłatę pobiera.\n")
    assert "[^" not in h and "440 zł" in h and "dalej. Opłatę" in h


# --- OCR: indeks gorny jako [N] za liczba (Refs #73), fragmenty z data/ocr_uklad ---
def test_ocr_indeks_gorny_w_nawiasie_w_tresci():
    h = konwertuj("Art. 5.\n\n1. w terminie, o którym mowa w art. 94[6] pkt 2 oraz w art. 94[9]§ 3 ustawy\n", ocr=True)
    assert "art. 94^6 pkt 2" in h and "art. 94^9§ 3" in h and "[6]" not in h


def test_ocr_indeks_gorny_w_numeracji_punktu_i_artykulu():
    h = konwertuj("Art. 23[1].\n\n1. Treść.\n\n3[1]) punkt.\n", ocr=True)
    assert {"arti_23_1", "arti_23_1-para_1", "arti_23_1-para_1-pint_3_1"} <= _ids(h)


def test_bez_ocr_nawias_kwadratowy_zostaje():
    assert "[6]" in konwertuj("Art. 5.\n\nTreść 94[6] tekst.\n")


def test_artykuly_rzymskie_w_przepisach_wprowadzajacych():
    import tekst_do_html as T
    t = "### Art. I.\nKodeks wchodzi w życie.\n### Art. II. § 1. Tracą moc:\n1) dekret;\n### Art. III.\nW kodeksie art. 5 otrzymuje brzmienie:\n„Art. 5. Nowe.\nArt. IV. Dalej."
    ids = __import__("re").findall(r'id="([^"]+)"', T.konwertuj(t))
    assert ids == ["arti_I", "arti_II", "arti_II-para_1", "arti_II-para_1-pint_1", "arti_III", "arti_IV"]
    assert T.rzymska("XLIX") == 49 and not T.artykuly_rzymskie("Art. 1. Zmiana.\nArt. I. Cytat.")


def test_ustep_z_przypisem_sklejony_z_poprzednim_przepisem():
    t = ("### Art. 25.\n\n1\\. Środki Funduszu przeznacza się na:\n\n1\\) premie;\n\n2\\) promocję Funduszu. 2.15) Wolne środki mogą być lokowane.\n\n"
         "### Art. 26.\n\n1\\. Stosuje się art. 5 ust. 2.15) Ustawa nie stoi temu na przeszkodzie.")
    h = konwertuj(t)
    assert 'id="arti_25-para_2"' in h and 'id="arti_26-para_2"' not in h
    assert "2. Wolne środki mogą być lokowane." in h


def test_wyliczenie_z_kropka_nie_jest_sklejonym_ustepem():
    h = konwertuj("### Art. 1.\n\nWartości: 1.1) Opis; 1.2) Drugi.\n\n### Art. 2.\n\n1\\. Zgodnie z art. 5 lit. 2.15) Ustawa stosuje się dalej.")
    assert "para_" not in h.split("arti_2")[0] and 'id="arti_2-para_2"' not in h


def test_ocr_doklejony_kolejny_artykul():
    from tekst_do_html import rozetnij_artykuly
    t = "Art. 1. Zmiana.\nArt. 2. Przepisy zachowują moc. Art. 3. Ustawa wchodzi w życie. Art. 9. Cytat."
    assert rozetnij_artykuly(t).split("\n") == ["Art. 1. Zmiana.", "Art. 2. Przepisy zachowują moc.", "Art. 3. Ustawa wchodzi w życie. Art. 9. Cytat."]
    assert rozetnij_artykuly(t + "\nArt. 3. Inny.") == t + "\nArt. 3. Inny."
