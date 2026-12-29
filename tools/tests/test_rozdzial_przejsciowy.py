"""Odeslanie do uchylonego przepisu z rozdzialu przepisow przejsciowych to historia, nie wada; do nieistniejacego zostaje (#123)."""
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import check_refs  # noqa: E402
import gen_lean  # noqa: E402

ART = '<div class="unit unit_arti pro-text" id="arti_{0}">Art. {0}. {1}</div>'


def _akt(tmp_path, tytul, odeslanie="art. 1"):
    f = tmp_path / "a.html"
    f.write_text("<html><body>" + "\n".join([
        "<p>Rozdział 1 Przepisy ogólne</p>", ART.format(1, "(uchylony)"), ART.format(2, "Minister wydaje zgodę."),
        f"<p>{tytul}</p>", ART.format(3, f"Do wniosków stosuje się przepisy {odeslanie}.")]) + "</body></html>", encoding="utf-8")
    _, _, _, brak, uchylone = gen_lean.generuj_pelny(str(f), "DU/2000/1", "Ustawa")
    return brak, uchylone


def test_rozdzial_przejsciowy(tmp_path):
    for tytul in ("Rozdział 2 Przepisy przejściowe i końcowe", "DZIAŁ IX Przepisy epizodyczne", "Rozdział 4a Przepisy dostosowujące"):
        assert _akt(tmp_path, tytul)[1] == [], tytul


def test_zwykly_rozdzial_zostaje_wada(tmp_path):
    assert len(_akt(tmp_path, "Rozdział 2 Postępowanie")[1]) == 1


def test_nieistniejacy_cel_zostaje(tmp_path):
    """W kontrolach 5 z takich odeslan bylo prawdziwa wada (np. DU/2011/981 art. 210), wiec decyduje ocena pojedyncza."""
    assert len(_akt(tmp_path, "Rozdział 2 Przepisy przejściowe", "art. 2 ust. 4")[0]) == 1


def test_naglowek_w_osobnym_wierszu_i_spis_tresci():
    h = ('<li><a href="#c2">Rozdział 2 - Przepisy przejściowe</a></li><h3>Rozdział 1</h3><h3>Zasady</h3><div id="chpt_1-arti_1">Art. 1.</div>'
         '<h3>Rozdział 2</h3><h3>Przepisy <b>przejściowe</b></h3><div id="chpt_2-arti_2">Art. 2.</div>')
    assert check_refs.artykuly_przejsciowe(h) == {"chpt_2-arti_2"}


def test_podobny_tytul_to_nie_przepisy_przejsciowe():
    for tytul in ("Obowiązki wprowadzającego sprzęt", "Egzamin końcowy", "Postępowanie dostosowujące"):
        h = f'<p>Rozdział 2 {tytul}</p><div id="arti_2">Art. 2.</div>'
        assert check_refs.artykuly_przejsciowe(h) == set(), tytul


def test_naglowek_w_cytowanym_brzmieniu():
    h = ('<div id="arti_1">Art. 1. W ustawie dodaje się:</div><div>„Art. 5a. Tekst.</div><p>Rozdział 9 Przepisy przejściowe</p><div>Art. 6. Tekst.”</div>'
         '<div id="arti_2">Art. 2.</div>')
    assert check_refs.artykuly_przejsciowe(h) == set()
