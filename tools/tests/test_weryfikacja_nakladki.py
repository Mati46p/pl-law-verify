import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import weryfikacja_nakladki as W  # noqa: E402


def test_klasy_roznicy():
    k = W.klasa_roznicy
    assert k(None, "x") == "brakujaca"
    assert k("x", None) == "nadmiarowa"
    assert k("tekst", "(uchylony)") == "rozna:nie_uchylona_a_tj_uchylona"
    assert k("(uchylony)", "tekst") == "rozna:uchylona_a_tj_nie"
    assert k("ala ma kota", "ala ma kota,") == "rozna:tylko_interpunkcja"
    assert k("ala", "ala ma kota") == "rozna:wynik_krotszy"
    assert k("ala ma kota psa", "ala ma kota") == "rozna:wynik_dluzszy"
    assert k("abc def", "xyz uvw") == "rozna:inna_tresc"


def test_porownaj_zgodnosc():
    a = W.Tekst("Art. 1. Pierwszy.\nArt. 2. Drugi.\n")
    b = W.Tekst("Art. 1. Pierwszy.\nArt. 2. Inny.\nArt. 3. Trzeci.\n")
    r = W.porownaj(a, b)
    assert r["jednostek"] == 3 and r["zgodne"] == 1
    assert r["klasy"]["brakujaca"] == 1
    assert r["zgodnosc"] == round(1 / 3, 4)


def test_porownaj_typografia_nie_liczy_sie():
    a = W.Tekst("Art. 1. Ala  ma kota.\n")
    b = W.Tekst("Art. 1. Ala ma kota.\n")
    assert W.porownaj(a, b)["zgodnosc"] == 1.0


def test_zrodla_historia_kolejne_tj(tmp_path, monkeypatch):
    monkeypatch.setattr(W, "DANE", tmp_path)
    k = tmp_path / "html_tj_hist" / "2000_5"
    k.mkdir(parents=True)
    (k / "2005_3.html").write_text("<p>x</p>", encoding="utf-8")
    (k / "2010_9.html").write_text("<p>y</p>", encoding="utf-8")
    (k / "2012_1.html").write_text("", encoding="utf-8")  # pusty: pomijany
    (k / "2012_1.pdf").write_bytes(b"%PDF")
    zr = W.zrodla_historia("DU/2000/5")
    assert sorted(zr) == ["DU/2005/3", "DU/2010/9"]
    assert W.zrodla_historia("DU/1999/1") == {}
