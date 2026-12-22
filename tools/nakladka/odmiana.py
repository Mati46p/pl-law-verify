"""Dopasowanie odmienionych form wyrazow w poleceniach noweli (Refs #101).

Nowela podaje wyrazy w mianowniku ("podmiot gospodarczy" zastepuje sie wyrazami "przedsiebiorca"), a tekst ma forme odmieniona
("podmiotem gospodarczym"). Gdy polecenie wprost dopuszcza odmiane ("w roznych przypadkach", "uzyte w odpowiednich przypadkach")
i dokladne dopasowanie zawiodlo, szukamy ciagu wyrazow po lematach (Morfeusz 2, offline), a forme docelowa odmieniamy do
przypadka i liczby znalezionej formy. Zero zgadywania: niejednoznaczny lemat, przypadek, rodzaj albo brak formy = `None`
(wywolujacy zostawia `wyrazy_nie_znalezione`).

Model frazy: glowa (pierwszy rzeczownik) z przymiotnikami przed i tuz po niej odmienia sie (region zgody); od drugiego rzeczownika
po glowie dopelnienie ("Urzedu Ochrony Panstwa") zostaje w formie z polecenia.
"""
import re
from functools import lru_cache

try:
    import morfeusz2
except ImportError:  # biblioteka opcjonalna: bez niej odmiana jest wylaczona
    morfeusz2 = None

PRZYPADKI = {"nom", "gen", "dat", "acc", "inst", "loc", "voc"}
RODZAJE = {"m1", "m2", "m3", "f", "n", "n1", "n2", "p1", "p2", "p3"}
LICZBY = {"sg", "pl"}
NIEODMIENNE = {"prep", "conj", "comp", "qub", "adv", "part"}
SLOWO = re.compile(r"\w+")
POCZATEK_ZDANIA = re.compile(r"(?:^|\n|[.:]\s+|\.\s*\)?\s+)(?:(?:Art\.|§)?\s*\d+\w*(?:\^\w+)?[.)]\s+|[a-z]{1,3}\)\s+|[-–]\s+)*$")

_M = None


def dostepna() -> bool:
    return morfeusz2 is not None


def _morf():
    global _M
    if _M is None:
        _M = morfeusz2.Morfeusz()
    return _M


def _pola(tag: str):
    """'subst:sg:nom.acc:m3' -> (pos, liczby, przypadki, rodzaje, reszta)."""
    p = tag.split(":")
    liczby, przyp, rodz, reszta = set(), set(), set(), []
    for f in p[1:]:
        zb = set(f.split("."))
        if zb <= LICZBY:
            liczby = zb
        elif zb <= PRZYPADKI:
            przyp = zb
        elif zb <= RODZAJE:
            rodz = zb
        else:
            reszta.append(f)
    return p[0], liczby, przyp, rodz, tuple(reszta)


def _lemat(l: str) -> str:
    return l.split(":")[0].lower()


@lru_cache(maxsize=50000)
def analizy(slowo: str):
    """-> krotka (lemat, pos, liczby, przypadki, rodzaje, reszta) interpretacji calego slowa."""
    out = []
    for i, k, (form, lemat, tag, _, _) in _morf().analyse(slowo):
        if i == 0 and k == 1:
            pos, li, pr, ro, re_ = _pola(tag)
            out.append((_lemat(lemat), pos, frozenset(li), frozenset(pr), frozenset(ro), re_))
    # "minister", "prezes", "dyrektor": obok rzeczownika meskiego slownik ma nieodmienny zenski (pani minister); w ustawie to nazwa organu
    zwykle = [a for a in out if not (a[1] == "subst" and len(a[3]) >= 6 and a[2] == LICZBY and a[4] == {"f"})]
    if any(a[1] == "subst" for a in zwykle):
        out = zwykle
    return tuple(dict.fromkeys(out))


def _rzeczownik(a) -> bool:
    return a[1] in ("subst", "depr", "ger")


def _granica(slowa: list[str]) -> int:
    """Indeks pierwszego slowa dopelnienia (drugi rzeczownik po glowie); len(slowa), gdy brak."""
    glowa = None
    for i, w in enumerate(slowa):
        if any(_rzeczownik(a) for a in analizy(w)):
            if glowa is None:
                glowa = i
            else:
                return i
    return len(slowa)


def _pasuje(a_tekst, lematy: set) -> list:
    return [a for a in a_tekst if a[0] in lematy]


def _pary(analizy_) -> set:
    return {(p, n) for a in analizy_ for p in a[3] for n in a[2]}


def _znajdz(reg: str, szukaj: str):
    """-> lista (start, koniec, pary) dla wszystkich dopasowan po lematach albo None (niejednoznacznosc)."""
    tw = szukaj.replace("\xa0", " ").split()
    if not tw or not all(w.isalpha() for w in tw):
        return None
    lem_tw = []
    for w in tw:
        an = analizy(w)
        if not an:
            return None
        lem_tw.append({a[0] for a in an})
    gr = _granica(tw)
    toks = [(m.start(), m.end(), m.group()) for m in SLOWO.finditer(reg)]
    trafienia = []
    n = len(tw)
    for i in range(len(toks) - n + 1):
        okno = toks[i:i + n]
        if any(reg[okno[j][1]:okno[j + 1][0]].strip(" \xa0\t\n") or not reg[okno[j][1]:okno[j + 1][0]] for j in range(n - 1)):
            continue
        wielka = okno[0][2][0].isupper() and tw[0][0].islower()  # poczatek zdania: "Minister ..." przy "minister" w poleceniu
        if wielka and not POCZATEK_ZDANIA.search(reg[:okno[0][0]]):
            continue
        if any(okno[j][2][0].isupper() != tw[j][0].isupper() for j in range(1 if wielka else 0, n)):
            continue
        pary, ok = None, True
        for j in range(n):
            dop = _pasuje(analizy(okno[j][2]), lem_tw[j])
            if not dop:
                ok = False
                break
            if j < gr and not any(a[1] in NIEODMIENNE for a in analizy(tw[j])):  # "i gimnazjum": spojnik nie ma przypadka
                pj = _pary(dop)
                pary = pj if pary is None else pary & pj
        if ok and (pary is None or pary):
            trafienia.append((okno[0][0], okno[-1][1], pary or set(), [t[2] for t in okno]))
    return trafienia


def _formy(slowo: str, przyp: str, liczba: str, rodzaje_glowy: set, glowa: bool):
    """Forma slowa (podanego w mianowniku) w zadanym przypadku i liczbie; None, gdy brak albo niejednoznaczna."""
    wyniki = set()
    nom = [a for a in analizy(slowo) if "nom" in a[3]]
    if not nom:
        return None
    for lemat, pos, li, pr, ro, reszta in nom:
        for g in _morf().generate(lemat):
            f, l2, tag, _, _ = g
            if _lemat(l2) != lemat:
                continue
            p2, li2, pr2, ro2, re2 = _pola(tag)
            if p2 != pos or re2 != reszta or liczba not in li2 or przyp not in pr2:
                continue
            if glowa:
                if not (ro2 & ro):
                    continue
            elif rodzaje_glowy and ro2 and not (ro2 & rodzaje_glowy):
                continue
            wyniki.add(f)
    return wyniki.pop() if len(wyniki) == 1 else None


def _forma_docelowa(zamien: str, pary: set):
    """Fraza `zamien` (mianownik) odmieniona do jedynego przypadku/liczby z `pary`; None, gdy niejednoznaczne."""
    tz = zamien.replace("\xa0", " ").split()
    if not tz or not all(w.isalpha() for w in tz):
        return None
    gr = _granica(tz)
    glowa_i = next((i for i, w in enumerate(tz) if any(_rzeczownik(a) for a in analizy(w))), None)
    rod_glowy = set()
    if glowa_i is not None:
        rod_glowy = {r for a in analizy(tz[glowa_i]) if "nom" in a[3] and _rzeczownik(a) for r in a[4]}
    frazy = set()
    for przyp, liczba in pary:
        czesci = []
        for j, w in enumerate(tz):
            if j >= gr:
                czesci.append(w)
                continue
            an = analizy(w)
            if not an:
                return None
            if all(a[1] in NIEODMIENNE for a in an):
                czesci.append(w)
                continue
            f = _formy(w, przyp, liczba, rod_glowy, j == glowa_i)
            if f is None:
                return None
            czesci.append(f[0].upper() + f[1:] if w[0].isupper() else f)
        frazy.add(" ".join(czesci))
    return frazy.pop() if len(frazy) == 1 else None


def zamien_odmienione(reg: str, szukaj: str, zamien: str | None):
    """Zamienia (zamien=None: usuwa) wszystkie odmienione wystapienia `szukaj` w `reg`. -> nowy tekst albo None
    (brak dopasowania, niejednoznacznosc lub brak formy docelowej: nic nie zmieniamy)."""
    if not dostepna():
        return None
    try:
        tr = _znajdz(reg, szukaj)
        if not tr:
            return None
        zam = []
        for s, k, pary, _ in tr:
            if zamien is None:
                zam.append((s, k, ""))
                continue
            f = _forma_docelowa(zamien, pary)
            if f is None:
                return None
            zam.append((s, k, f[0].upper() + f[1:] if reg[s].isupper() and szukaj.strip()[0].islower() else f))
    except Exception:  # biblioteka morfologiczna nie moze zepsuc nakladki
        return None
    out, poz = [], 0
    for s, k, f in zam:
        out.append(reg[poz:s])
        out.append(f)
        poz = k
    out.append(reg[poz:])
    return "".join(out)
