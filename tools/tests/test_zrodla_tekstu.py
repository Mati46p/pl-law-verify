"""Wybor zrodla tekstu dla ExtActs jak w build_all (Refs #82)."""
import json
import pathlib
import sys
import tempfile

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import build_all  # noqa: E402
import zrodla_tekstu  # noqa: E402


def uklad() -> tuple[pathlib.Path, pathlib.Path, pathlib.Path]:
    root = pathlib.Path(tempfile.mkdtemp())
    data = root / "data"
    for k in ("html", "html_tj", "tekst_aktualny"):
        (data / k).mkdir(parents=True)
    (root / "results").mkdir()
    (root / "samples").mkdir()
    return root, data, pathlib.Path(tempfile.mkdtemp())


def test_priorytet_tekst_aktualny_nad_tj_nad_html():
    root, data, tmp = uklad()
    for k, stem in (("html", "2020_1"), ("html", "2020_2"), ("html_tj", "2020_2"), ("html", "2020_3"),
                    ("html_tj", "2020_3"), ("html_tj", "2020_4")):
        (data / k / f"{stem}.html").write_text("<p>x</p>", encoding="utf-8")
    (data / "tekst_aktualny" / "2020_3.txt").write_text("Art. 1. Tresc.\n", encoding="utf-8")
    (root / "results" / "tekst_aktualny.json").write_text(json.dumps({"akty": [
        {"akt": "DU/2020/3", "zrodlo": "lawcodex", "czy_aktualny": True, "data_wersji": "2020-01-01"}]}), encoding="utf-8")
    w = zrodla_tekstu.zrodla_dla_ext(root, data, tmp)
    assert w["2020_1"].parent.name == "html"
    assert w["2020_2"].parent.name == "html_tj"
    assert w["2020_3"].parent == tmp and 'id="arti_1"' in w["2020_3"].read_text(encoding="utf-8")
    assert w["2020_4"].parent.name == "html_tj"


def test_pusty_tj_wraca_do_pierwotnego_a_akt_bez_tekstu_odpada():
    root, data, tmp = uklad()
    (data / "html_tj" / "2020_1.html").write_text("", encoding="utf-8")
    (data / "html" / "2020_1.html").write_text("<p>x</p>", encoding="utf-8")
    (data / "html_tj" / "2020_2.html").write_text("", encoding="utf-8")
    w = zrodla_tekstu.zrodla_dla_ext(root, data, tmp)
    assert w["2020_1"].parent.name == "html" and "2020_2" not in w


def test_ocr_zapasowy_bez_katalogu_to_none():
    root, data, tmp = uklad()
    assert zrodla_tekstu.tekst_z_ocr_zapasowy(data, "2020_1", tmp) is None


def test_build_all_deleguje_do_wspolnego_modulu():
    assert build_all.znajdz_html.__module__ == "build_all"
    assert build_all.zrodla_tekstu is zrodla_tekstu


def test_akt_z_wykazu_bez_pliku_dostaje_ocr():
    root, data, tmp = uklad()
    (data / "ocr_uklad" / "2020_5").mkdir(parents=True)
    (data / "ocr_uklad" / "2020_5" / "p-1.txt").write_text("USTAWA\nz dnia 1 stycznia 2020 r.\nArt. 1. Tresc.\n", encoding="utf-8")
    (root / "results" / "tekst_aktualny.json").write_text(json.dumps({"akty": [
        {"akt": "DU/2020/5", "zrodlo": "ocr_uklad", "czy_aktualny": False, "data_wersji": "2020-01-01"}]}), encoding="utf-8")
    w = zrodla_tekstu.zrodla_dla_ext(root, data, tmp)
    assert w["2020_5"].name == "2020_5.html" and "arti_1" in w["2020_5"].read_text(encoding="utf-8")


ZASLEPKA = ('<html><body><div class="parts"><section id="part_1"><a HREF="https://api.sejm.gov.pl/eli/acts//text.pdf">'
            'patrz oryginał</a></section></div><script>var tree=[{"id":"part_1","children":[]}];</script></body></html>')


def test_zaslepka_wykryta_a_normalny_html_nie():
    root, data, tmp = uklad()
    (data / "html" / "1945_1.html").write_text(ZASLEPKA, encoding="utf-8")
    (data / "html" / "2020_1.html").write_text('<div id="arti_1">Art. 1.</div> patrz oryginał', encoding="utf-8")
    (data / "html" / "2020_2.html").write_text("<p>" + "x " * 6000 + "patrz oryginał</p>", encoding="utf-8")
    assert zrodla_tekstu.jest_zaslepka(data / "html" / "1945_1.html")
    assert not zrodla_tekstu.jest_zaslepka(data / "html" / "2020_1.html")
    assert not zrodla_tekstu.jest_zaslepka(data / "html" / "2020_2.html")
    assert set(zrodla_tekstu.znajdz_html(root, data)) == {"2020_1", "2020_2"}


def test_zaslepka_zastepowana_lawcodex_a_bez_lawcodex_odpada():
    root, data, tmp = uklad()
    (data / "html" / "1945_115.html").write_text(ZASLEPKA, encoding="utf-8")
    (data / "html" / "1945_116.html").write_text(ZASLEPKA, encoding="utf-8")
    (data / "lawcodex" / "ustawy" / "1945").mkdir(parents=True)
    (data / "lawcodex" / "ustawy" / "1945" / "du-1945-115-o-czyms.md").write_text(
        '---\ntitle: "x"\n---\n\n# Ustawa\n\n## Art. 1.\n\nTresc.\n\n## Art. 2.\n\nInna.\n', encoding="utf-8")
    w = zrodla_tekstu.zrodla_dla_ext(root, data, tmp)
    assert 'id="arti_1"' in w["1945_115"].read_text(encoding="utf-8") and w["1945_115"].parent == tmp
    assert "1945_116" not in w


def test_krotki_akt_z_para_i_patrz_oryginal_nie_jest_zaslepka():
    root, data, tmp = uklad()
    f = data / "html" / "2020_9.html"
    f.write_text('<div id="para_1">Tresc.</div> patrz oryginał', encoding="utf-8")
    assert not zrodla_tekstu.jest_zaslepka(f)
