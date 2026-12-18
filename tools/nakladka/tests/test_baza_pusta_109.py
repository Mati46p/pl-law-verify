"""Pusty tekst bazowy (data/html, st_size == 0): pobranie przez pobierz.pobierz; brak -> brak_tekstu_bazy (Refs #109)."""
import json
import sys
from pathlib import Path

TOOLS = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(TOOLS))
sys.path.insert(0, str(TOOLS / "nakladka"))
import weryfikacja_nakladki as W  # noqa: E402

AKT = "DU/2005/1538"


def _przygotuj(tmp_path, monkeypatch):
    monkeypatch.setattr(W, "DANE", tmp_path)
    (tmp_path / "html").mkdir()
    (tmp_path / "html" / "2005_1538.html").write_bytes(b"")  # pusty tekst bazowy
    return tmp_path


def test_pusty_plik_pobrany_tekst_uzyty(tmp_path, monkeypatch):
    dane = _przygotuj(tmp_path, monkeypatch)
    pobrany = dane / "nowele_html" / "2005_1538.html"
    pobrany.parent.mkdir()
    pobrany.write_text("<html>tekst</html>", encoding="utf-8")
    wywolania = []

    def fake(eli):
        wywolania.append(eli)
        return pobrany

    monkeypatch.setattr(W, "pobierz_akt", fake)
    monkeypatch.setattr(W, "POBIERAJ_BAZE", True)
    brak = []
    zr = W.zrodla(AKT, {"references": {}}, {}, brak)
    assert wywolania == [AKT]
    assert zr[AKT] == pobrany
    assert brak == []


def test_pusty_plik_brak_pobrania_powod_brak_tekstu_bazy(tmp_path, monkeypatch):
    dane = _przygotuj(tmp_path, monkeypatch)
    monkeypatch.setattr(W, "pobierz_akt", lambda eli: None)
    monkeypatch.setattr(W, "POBIERAJ_BAZE", True)
    brak = []
    zr = W.zrodla(AKT, {"references": {}}, {}, brak)
    assert AKT not in zr
    assert brak == [AKT]

    # calym przebiegiem main(): akt ma w wyniku powod brak_tekstu_bazy
    (dane / "acts" / "2005").mkdir(parents=True)
    (dane / "acts" / "2005" / "1538.json").write_text(
        json.dumps({"title": "ustawa", "references": {}}), encoding="utf-8")
    monkeypatch.setattr(W.nowele_po_tj, "wczytaj_listy", lambda: {})
    wyjscie = dane / "wyjscie.json"
    monkeypatch.setattr(sys, "argv", ["weryfikacja", "--akty", AKT, "--wyjscie", str(wyjscie)])
    W.main()
    wynik = json.loads(wyjscie.read_text(encoding="utf-8"))
    assert AKT in wynik["brak_tekstu_bazy"]  # informacyjnie, akt nie jest pomijany w calosci
    assert {"akt": AKT, "pominieta": "brak_tekstu_bazy"} not in wynik["pominiete"]


def test_tj_z_references_bez_sieci(tmp_path, monkeypatch):
    _przygotuj(tmp_path, monkeypatch)
    wywolania = []
    monkeypatch.setattr(W, "pobierz_akt", lambda eli: wywolania.append(eli))
    assert W.sciezka_tj("DU/2010/5") is None
    assert wywolania == []
