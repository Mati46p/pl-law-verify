"""Testy dowodu braku zmiany (Refs #105)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from dowod_braku_zmiany import ocen, wynik_aktu  # noqa: E402

META = {"title": "Ustawa z dnia 18 marca 1935 r. o pobieraniu odsetek od zaległości w podatkach państwowych.",
        "address": "WDU19350220129"}
BAZOWA = {"title": "Ustawa z dnia 10 marca 1934 r. o zmianie ustawy o Funduszu Obrotowym Reformy Rolnej.",
          "address": "WDU19340250190"}
WSTEP = "Art. 1. " + "Przepisy niniejsze wchodza w zycie z dniem ogloszenia. " * 8


def wynik(tekst, meta=META, tytul="Ustawa z dnia 1 maja 1946 r. o podatkach."):
    return ocen(meta, None if tekst is None else WSTEP + tekst, tytul)["wynik"]


def test_data_i_tytul_przez_adres():
    assert wynik("W ustawie z dnia 18 marca 1935 r. (Dz. U. R. P. Nr 22, poz. 129) o pobieraniu odsetek "
                 "od zaległości w podatkach państwowych skreśla się art. 2.") == "wskazana"


def test_odmieniony_tytul_kodeksu():
    meta = {"title": "Ustawa z dnia 23 kwietnia 1964 r. - Kodeks cywilny.", "address": "WDU19640160093"}
    assert wynik("W ustawie z dnia 23 kwietnia 1964 r. - Kodeksie cywilnym uchyla się art. 5.", meta) == "wskazana"
    assert wynik("W Kodeksie cywilnym uchyla się art. 5.", meta) == "nie_wiadomo"


def test_inna_ustawa_z_tej_samej_daty():
    assert wynik("W ustawie z dnia 18 marca 1935 r. o izbach lekarskich skreśla się art. 2.") \
        == "powiazanie_bez_zmiany"


def test_wykaz_publikacyjny_innej_ustawy():
    w = ocen(BAZOWA, WSTEP + "W ustawie z dnia 9 marca 1932 r. o Funduszu Obrotowym Reformy Rolnej "
             "(Dz. U. R. P. z 1932 r. Nr 26, poz. 229 i z 1934 r. Nr 25, poz. 190) skreśla się art. 3.", "Ustawa")
    assert w["wynik"] == "powiazanie_bez_zmiany"
    assert "9 marca 1932" in w["dowod"]


def test_odeslanie_bez_daty_do_ustawy_bazowej():
    assert wynik("W art. 3 dekretu uchyla się pobieranie odsetek od zaległości w podatkach państwowych.") \
        == "nie_wiadomo"


def test_zaslepka_i_brak_tekstu():
    assert ocen(META, "Ustawa", "Ustawa")["wynik"] == "nie_wiadomo"
    assert wynik(None) == "nie_wiadomo"


def test_orzeczenie_tk():
    assert wynik(None, tytul="Wyrok Trybunału Konstytucyjnego z dnia 1 maja 2001 r.") == "orzeczenie_tk"


def test_wynik_aktu():
    assert wynik_aktu([{"wynik": "powiazanie_bez_zmiany"}, {"wynik": "orzeczenie_tk"}]) == "powiazanie_bez_zmiany"
    assert wynik_aktu([{"wynik": "powiazanie_bez_zmiany"}, {"wynik": "nie_wiadomo"}]) == "nie_wiadomo"
    assert wynik_aktu([]) == "nie_wiadomo"


def test_przypis_ze_zmianami_innego_aktu():
    lista = "nr 1, poz. 2, " * 20
    assert wynik("Zmiany wymienionej ustawy zostaly ogloszone w Dz. U. z 1935 r. " + lista + "Nr 22, poz. 129.") \
        == "powiazanie_bez_zmiany"


def test_brzmienie_nadane_przez_nasza_ustawe():
    assert wynik("Art. 5 ustawy bazowej w brzmieniu nadanym przez ustawę z dnia 18 marca 1935 r. o pobieraniu "
                 "odsetek od zaległości w podatkach państwowych traci moc.") == "nie_wiadomo"


def test_orzeczenie_bez_tytulu_w_metadanych():
    assert ocen(META, "WYROK TRYBUNAŁU KONSTYTUCYJNEGO z dnia 4 marca 2014 r. " + WSTEP, "")["wynik"] == "orzeczenie_tk"


def test_data_z_odstepem_w_dniu_nie_daje_braku_zmiany():
    """DU/1994/306: OCR czyta "1 5 lutego 1992", a obwieszczenie odbiera moc art. 7 naszej ustawy (Refs #105)."""
    import dowod_braku_zmiany as D
    meta = {"title": "Ustawa z dnia 15 lutego 1992 r. o zmianie niektórych ustaw dotyczących zatrudnienia oraz zaopatrzenia emerytalnego",
            "address": "WDU19920210084"}
    baza = "Stwierdza się utratę mocy obowiązującej art. 7 ustawy z dnia 1 5 lutego 1992 r. o zmianie niektórych ustaw dotyczących zatrudnienia oraz zaopatrzenia emerytalnego"
    dalej = " w brzmieniu nadanym art. 1 pkt 1 ustawy z dnia 5 czerwca 1992 r. o czymś innym. " + "Tekst uzasadnienia. " * 30
    assert D.ocen(meta, baza + " (Dz.U. Nr 21, poz. 84)" + dalej, "Obwieszczenie Prezesa").get("wynik") == "wskazana"
    assert D.ocen(meta, baza + dalej, "Obwieszczenie Prezesa").get("wynik") == "nie_wiadomo"
