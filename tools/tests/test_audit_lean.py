import os
import sys

KORZEN = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(KORZEN, "tools"))
import audit_lean  # noqa: E402


def _plik(tmp_path, tekst):
    katalog = tmp_path / "PlLaw"
    katalog.mkdir(exist_ok=True)
    (katalog / "A.lean").write_text(tekst, encoding="utf-8")
    return tmp_path


def test_sorry_w_komentarzu_linii_jest_ok(tmp_path):
    korzen = _plik(tmp_path, "-- sorry tu zostawione\ndef x := 1\n")
    assert audit_lean.main([str(korzen)]) == 0


def test_sorry_w_kodzie_jest_bledem(tmp_path, capsys):
    korzen = _plik(tmp_path, "def x := 1\ntheorem t : 1 = 1 := by sorry\n")
    assert audit_lean.main([str(korzen)]) == 1
    assert "A.lean:2: sorry" in capsys.readouterr().out


def test_blok_komentarza_z_sorry_jest_ok(tmp_path):
    korzen = _plik(tmp_path, "/- sorry\n  admit -/\ndef x := 1\n")
    assert audit_lean.main([str(korzen)]) == 0


def test_zagniezdzony_komentarz_maskuje_tylko_wewnatrz(tmp_path, capsys):
    tekst = "/- a /- sorry -/ sorry -/\naxiom zla : False\n"
    korzen = _plik(tmp_path, tekst)
    assert audit_lean.main([str(korzen)]) == 1
    wyjscie = capsys.readouterr().out
    assert "A.lean:2: axiom" in wyjscie
    assert "A.lean:1" not in wyjscie


def test_string_z_slowem_jest_ok(tmp_path):
    korzen = _plik(tmp_path, 'def napis := "sorry, axiom, extern"\n')
    assert audit_lean.main([str(korzen)]) == 0


def test_escape_w_stringu_nie_konczy_literalu(tmp_path, capsys):
    tekst = 'def a := "cytat \\" sorry"\ndef b := sorry\n'
    korzen = _plik(tmp_path, tekst)
    assert audit_lean.main([str(korzen)]) == 1
    assert "A.lean:2: sorry" in capsys.readouterr().out


def test_nazwa_zawierajaca_slowo_nie_jest_trafieniem(tmp_path):
    korzen = _plik(tmp_path, "def my_sorry_lemat := 1\ndef axioms' := 2\n")
    assert audit_lean.main([str(korzen)]) == 0


def test_numery_linii_zachowane_po_komentarzu_blokowym(tmp_path, capsys):
    tekst = "/-\n\n\n-/\nextern foo\n"
    korzen = _plik(tmp_path, tekst)
    assert audit_lean.main([str(korzen)]) == 1
    assert "A.lean:5: extern" in capsys.readouterr().out


def test_repo_bez_trafien():
    assert audit_lean.main([audit_lean.KORZEN.as_posix()]) == 0


def test_katalog_pilot_jest_sprawdzany(tmp_path, capsys):
    (tmp_path / "Pilot").mkdir()
    (tmp_path / "Pilot" / "B.lean").write_text("def b := sorry\n", encoding="utf-8")
    assert audit_lean.main([str(tmp_path)]) == 1
    assert "Pilot/B.lean:1: sorry" in capsys.readouterr().out
