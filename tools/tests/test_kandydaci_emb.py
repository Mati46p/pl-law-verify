"""Parowanie kandydatow przez embeddingi (T012, Refs #61). Sztuczne wektory, bez pobierania modelu."""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import kandydaci as kd  # noqa: E402

# nazwa (po zamianie _ na spacje) -> wektor; "wypowiedzenie" ~ "rozwiazanie" (cos 0.95), "zaplata" prostopadla
WEK = {
    "wypowiedzenie": [1.0, 0.0, 0.0], "rozwiazanie": [0.95, 0.312, 0.0], "zaplata": [0.0, 0.0, 1.0],
    "pracodawca": [0.0, 1.0, 0.0], "zatrudniajacy": [0.0, 0.98, 0.199], "pracownik": [0.0, 0.0, 1.0],
}


def emb(teksty):
    v = np.array([WEK[t] for t in teksty], dtype="float32")
    return v / np.linalg.norm(v, axis=1, keepdims=True)


def norma(i, czyn, pod, mod):
    return {"id": i, "czynnosc": czyn, "podmiot": pod, "modalnosc": mod, "warunki": [], "wyjatki_od": [],
            "szczegolna_wobec": [], "przepis": "p", "cytat": "c"}


def test_domyslnie_tylko_identyczne():
    n = [norma("a", "wypowiedzenie", "pracodawca", "obowiazek"), norma("b", "rozwiazanie", "pracodawca", "zakaz")]
    assert kd.kandydaci(n) == []


def test_synonim_czynnosci_paruje_powyzej_progu():
    n = [norma("a", "wypowiedzenie", "pracodawca", "obowiazek"), norma("b", "rozwiazanie", "pracodawca", "zakaz")]
    w = kd.kandydaci(n, kd.Podobienstwo(emb, 0.9, 0.9))
    assert len(w) == 1 and w[0]["klasa"] == "sprzecznosc"
    assert w[0]["czynnosc_b"] == "rozwiazanie" and w[0]["podobienstwo_czynnosci"] >= 0.9
    assert kd.kandydaci(n, kd.Podobienstwo(emb, 0.99, 0.9)) == []   # prog wyzszy niz podobienstwo


def test_podobny_podmiot_i_rozny_podmiot():
    n = [norma("a", "wypowiedzenie", "pracodawca", "obowiazek"), norma("b", "wypowiedzenie", "zatrudniajacy", "zakaz")]
    assert len(kd.kandydaci(n, kd.Podobienstwo(emb, 0.9, 0.9))) == 1
    r = [norma("a", "wypowiedzenie", "pracodawca", "obowiazek"), norma("b", "wypowiedzenie", "pracownik", "zakaz")]
    assert kd.kandydaci(r, kd.Podobienstwo(emb, 0.9, 0.9)) == []


def test_rozna_czynnosc_nie_paruje_i_identyczne_bez_pola_b():
    n = [norma("a", "wypowiedzenie", "pracodawca", "obowiazek"), norma("b", "zaplata", "pracodawca", "zakaz"),
         norma("c", "wypowiedzenie", "pracodawca", "zakaz")]
    w = kd.kandydaci(n, kd.Podobienstwo(emb, 0.9, 0.9))
    assert [(k["a"], k["b"]) for k in w] == [("a", "c")]
    assert "czynnosc_b" not in w[0]


def test_modalnosci_nadal_filtruja():
    n = [norma("a", "wypowiedzenie", "pracodawca", "obowiazek"), norma("b", "rozwiazanie", "pracodawca", "uprawnienie")]
    assert kd.kandydaci(n, kd.Podobienstwo(emb, 0.9, 0.9)) == []


def test_regula_nadzbioru_warunkow_tylko_dla_identycznych_nazw():
    # ta sama nazwa: nadzbior warunkow = lex specialis (zrodlo "warunki")
    a, b = norma("a", "wypowiedzenie", "pracodawca", "obowiazek"), norma("b", "wypowiedzenie", "pracodawca", "zakaz")
    a["warunki"] = ["x"]
    w = kd.kandydaci([a, b], kd.Podobienstwo(emb, 0.9, 0.9))
    assert w[0]["klasa"] == "pozorna_lex_specialis" and w[0]["zrodlo_relacji"] == "warunki"
    # podobna, nie identyczna nazwa: regula nie dziala, zostaje sprzecznosc
    c = norma("c", "rozwiazanie", "pracodawca", "zakaz")
    w = kd.kandydaci([a, c], kd.Podobienstwo(emb, 0.9, 0.9))
    assert len(w) == 1 and w[0]["klasa"] == "sprzecznosc"
    # pole szczegolna_wobec dziala takze dla podobnych nazw
    a["szczegolna_wobec"] = ["c"]
    w = kd.kandydaci([a, c], kd.Podobienstwo(emb, 0.9, 0.9))
    assert w[0]["klasa"] == "pozorna_lex_specialis" and w[0]["zrodlo_relacji"] == "pole"
