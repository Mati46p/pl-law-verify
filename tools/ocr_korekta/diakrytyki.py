"""Przywracanie ogonkow: token spoza leksykonu -> wariant z ogonkami znany w leksykonie."""
import itertools

MAPA = {"a": "ą", "c": "ć", "e": "ę", "l": "ł", "n": "ń", "o": "ó", "s": "ś", "z": "źż"}
MAX_ZAMIAN = 3
MIN_DLUGOSC = 2
# zwyciezca przy wielu znanych wariantach: czestosc >= WSPOLCZYNNIK * druga najczestsza
WSPOLCZYNNIK = 20.0
# Minimalna czestosc kandydata. Na stronie bez ogonkow (udzial ogonkow < PROG_BEZ_OGONKOW)
# wystarczy niska; na stronie z normalnymi ogonkami brak jednego to rzadkosc, a "slowa spoza
# leksykonu" sa najczesciej prawdziwymi, rzadkimi formami (typowa/typowa) – bierzemy tylko
# bardzo czeste kandydaty (mogą, są, się...).
MIN_KAND_BEZ_OGONKOW = 20
MIN_KAND_NORMALNA = 500
PROG_BEZ_OGONKOW = 0.03


def _dopasuj_wielkosc(wzor: str, nowy: str) -> str:
    return "".join(n.upper() if w.isupper() else n for w, n in zip(wzor, nowy))


def warianty(slowo: str, max_zamian: int = MAX_ZAMIAN):
    """Wszystkie warianty z 1..max_zamian ogonkami (male litery), bez oryginalu."""
    male = slowo.lower()
    poz = [i for i, ch in enumerate(male) if ch in MAPA]
    for k in range(1, min(max_zamian, len(poz)) + 1):
        for kombinacja in itertools.combinations(poz, k):
            opcje = [MAPA[male[i]] for i in kombinacja]
            for wybor in itertools.product(*opcje):
                lista = list(male)
                for i, ch in zip(kombinacja, wybor):
                    lista[i] = ch
                yield "".join(lista)


def popraw(slowo: str, leks, wsp: float | None = None, max_zamian: int = MAX_ZAMIAN,
           min_kand: int = MIN_KAND_BEZ_OGONKOW):
    """Zwraca wariant (z zachowana wielkoscia liter) albo None.

    Dziala tylko, gdy slowa nie ma w leksykonie w ogole (czestosc 0): rzadka, ale prawdziwa
    forma (np. "typowa") nie jest "poprawiana" na inna. Przyjmuje wariant, gdy jest dokladnie jeden znany
    w leksykonie albo gdy najczestszy ma >= wsp razy wiecej wystapien niz drugi.
    """
    wsp = WSPOLCZYNNIK if wsp is None else wsp
    if len(slowo) < MIN_DLUGOSC or leks.czest(slowo) > 0 or any(ch.isdigit() for ch in slowo):
        return None
    znane = []
    for w in warianty(slowo, max_zamian):
        c = leks.czest(w)
        if c >= max(leks.min_czest, min_kand):
            znane.append((c, w))
    if not znane:
        return None
    znane.sort(reverse=True)
    if len(znane) == 1 or znane[0][0] >= wsp * znane[1][0]:
        return _dopasuj_wielkosc(slowo, znane[0][1])
    return None


def udzial_ogonkow(tekst: str) -> float | None:
    """Udzial liter z ogonkami wsrod liter; None, gdy za malo tekstu na ocene."""
    from .sciezki import OGONKI
    liter = sum(1 for ch in tekst if ch.isalpha())
    if liter < 200:
        return None
    return sum(1 for ch in tekst if ch in OGONKI) / liter


def min_kand_dla(tekst: str) -> int:
    u = udzial_ogonkow(tekst)
    return MIN_KAND_BEZ_OGONKOW if u is not None and u < PROG_BEZ_OGONKOW else MIN_KAND_NORMALNA
