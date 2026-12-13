"""Odeslania zewnetrzne aktu (do innych aktow) i status ich celu.

Uzycie: python tools/ext_refs.py plik.html [--dane KATALOG_DATA] [--out ext.json]

Zrodla odesłań (pole "sposob"):
  - "lexlink": <a class="pro-lexlink" href=".../eli/acts/DU/RRRR/POZ"> (zbiera parse_act.py),
  - "tekst": "ustawy z dnia D miesiaca RRRR r. o ..." dopasowane do metadanych. Kolejnosc dowodow
    (pole "metoda"):
      dzu    – nawias "(Dz. U. z RRRR r. poz. N)" zaraz po tytule; wskazuje cel, jesli zgadza sie z metadanymi
               (data uchwalenia = announcementDate) albo – gdy pozycji nie ma w metadanych – rok to rok daty lub
               kolejny; nawias z "t.j." / pozycja obwieszczenia o tekscie jednolitym -> akt pierwotny
               (odwrotna relacja z pola references["Inf. o tekscie jednolitym"]),
      data   – data uchwalenia (announcementDate = data w tytule, nie data ogloszenia) + poczatek tytulu,
      kodeks – nazwa "Kodeksu cywilnego" bez daty (jednoznaczny tytul "... - Kodeks X").
    Brak jednoznacznego dopasowania => dst = null. Rozporzadzenia, uchwaly itp. nie sa odeslaniami do ustaw
    (nie lapie ich DATA_RE).
    Odeslanie tekstowe pomijamy, gdy ten sam cel (albo ta sama pozycja "poz. N") ma lexlink
    w tej samej jednostce.

Dane (--dane, env PLLAW_DANE, ./data, ~/pl-law-verify/data; wybierany katalog z najwieksza liczba metadanych):
  - data/acts/RRRR/POZ.json – metadane ustaw (fetch_acts.py zapisuje TYLKO akty w mocy),
  - data/lists/DU_RRRR.json – pelna lista rocznika, wszystkie statusy (jesli pobrana).

Status celu:
  obowiazujacy  – status "obowiazujacy" / "akt posiada tekst jednolity" albo inForce = IN_FORCE,
  uchylony      – status "uchylony", "wygasniecie aktu", "nieobowiazujacy" albo inForce inne niz IN_FORCE,
  brak_w_danych – nie wiadomo: brak pozycji w metadanych, a rocznik nie ma pelnej listy
                  (w data/acts sa tylko akty w mocy, wiec brak pliku nie dowodzi, ze aktu nie ma),
                  tez nierozpoznany status i adresy spoza DU,
  nie_istnieje  – rocznik ma pelna liste (data/lists/DU_RRRR.json), a pozycji w niej nie ma,
  ambiguous     – "nie istnieje" podejrzane o wade parsera, nie prawa: >= 90% odeslan z aktu zrodlowego
                  (min. 5 z ustalonym celem) wskazuje nieistniejace cele (przypadek 1997_553, 1997_557).
                  Nie jest usterka prawa i nie daje twierdzen Lean o bledzie (#66).
"""
import argparse
import json
import os
import pathlib
import re
import sys
from collections import Counter

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import aktualnosc  # noqa: E402
import parse_act  # noqa: E402
from gen_lean import czysc_cytat  # noqa: E402
from check_refs import AMBIGUOUS, systemowy  # noqa: E402  (prog wady parsera: jedno miejsce, #66)

MIESIACE = {
    "stycznia": 1, "lutego": 2, "marca": 3, "kwietnia": 4, "maja": 5, "czerwca": 6,
    "lipca": 7, "sierpnia": 8, "września": 9, "października": 10, "listopada": 11, "grudnia": 12,
    # mianownik, spotykany w starych tekstach
    "styczeń": 1, "luty": 2, "marzec": 3, "kwiecień": 4, "maj": 5, "czerwiec": 6, "lipiec": 7,
    "sierpień": 8, "wrzesień": 9, "październik": 10, "listopad": 11, "grudzień": 12,
}
_M = "|".join(sorted(MIESIACE, key=len, reverse=True))
DATA_RE = re.compile(
    rf"\b(?P<rodz>ustaw(?:a|y|ie|ą|ę|o|ach|om|ami))\s+z\s+dnia\s+(?P<d>\d{{1,2}})\s+(?P<m>{_M})\s+(?P<y>\d{{4}})"
    r"(?:\s*r\.?)?(?P<ogon>[^()\n;]{0,160})",
    re.I,
)
DZU_RE = re.compile(
    r"\s*\(\s*(?P<tj>(?:tekst\s+jednolity|t\.\s*j\.)\s*:?\s*)?Dz\.\s*U\.\s*"
    r"(?:(?:z\s+)?(?P<rok>\d{4})\s*r?\.?\s*,?\s*)?(?:Nr\s+\d+\s*,?\s*)?poz\.\s*(?P<poz>\d+)",
    re.I,
)
KODEKS_RE = re.compile(r"\bKodeks(?:u|owi|em|ie)?\s+((?:[a-ząćęłńóśźż]+\s+){0,3}[a-ząćęłńóśźż]+)", re.I)
KODEKS_TYTUL_RE = re.compile(r"r\.?\s*[-\u2013\u2014]?\s*Kodeks\s+(.+?)\s*$", re.I)
POZ_RE = re.compile(r"poz\.\s*(\d+)")
ELI_RE = re.compile(r"^(DU|MP)/(\d{4})/(\d+)$")

OBOWIAZUJACY, UCHYLONY, BRAK, NIE_ISTNIEJE = "obowiazujacy", "uchylony", "brak_w_danych", "nie_istnieje"
def oznacz_niejednoznaczne(wynik: list[dict]) -> list[dict]:
    """Odeslania `nie_istnieje` z aktu o ulamku >= PROG_SYSTEMOWY takich odeslan dostaja status `ambiguous`."""
    z_celem = [r for r in wynik if r["dst"]]
    zle = [r for r in z_celem if r["status"] == NIE_ISTNIEJE]
    if systemowy(len(zle), len(z_celem)):
        for r in zle:
            r["status"] = AMBIGUOUS
    return wynik


def iso(d: str, m: str, y: str) -> str:
    return f"{int(y):04d}-{MIESIACE[m.lower()]:02d}-{int(d):02d}"


def slowa(t: str) -> list[str]:
    return re.findall(r"\w+", t.lower())


def ogon_tytulu(tytul: str) -> list[str]:
    """Slowa tytulu po dacie: 'Ustawa z dnia 18 listopada 2004 r. o zmianie ...' -> ['o','zmianie',...]."""
    m = re.search(r"\d{4}\s*r\.?\s*[-–]?\s*(.*)$", tytul or "", re.S)
    return slowa(m.group(1) if m else tytul or "")


def status_z_pola(status: str | None, in_force: str | None) -> str:
    s = (status or "").lower()
    if "nieobow" in s or "nie obow" in s or "uchyl" in s or "wygas" in s or "wygaś" in s:
        return UCHYLONY
    if "obowi" in s or "tekst jednolity" in s:
        return OBOWIAZUJACY
    if in_force:
        return OBOWIAZUJACY if in_force == "IN_FORCE" else UCHYLONY
    return BRAK


def _katalog_danych(jawny: str | None) -> pathlib.Path:
    if jawny:
        return pathlib.Path(jawny)
    if os.environ.get("PLLAW_DANE"):
        return pathlib.Path(os.environ["PLLAW_DANE"])
    kand = [pathlib.Path(__file__).resolve().parent.parent / "data", pathlib.Path.home() / "pl-law-verify" / "data"]
    return max(kand, key=lambda k: len(list((k / "acts").glob("*/*.json"))) if (k / "acts").exists() else -1)


class Metadane:
    """Metadane aktow: ELI -> rekord; pelne listy rocznikow, jesli sa; indeks po dacie."""

    def __init__(self, katalog: str | None = None, na_dzien: str | None = None) -> None:
        """`na_dzien` (ISO): cel uchylony PO tym dniu liczy sie jako obowiazujacy (#19). Data uchylenia z metadanych
        celu (repealDate/expirationDate) albo z `Akty uchylone` aktow uchylajacych (aktualnosc.indeks_uchylen);
        cel uchylony bez znanej daty zostaje uchylony. Bez `na_dzien` zachowanie dotychczasowe."""
        self.kat = _katalog_danych(katalog)
        self.na_dzien = na_dzien
        self.akty: dict[str, dict] = {}
        self.pelne: dict[int, dict[int, dict]] = {}
        for f in (self.kat / "acts").glob("*/*.json"):
            try:
                d = json.loads(f.read_text(encoding="utf-8"))
            except (OSError, ValueError):
                continue
            self.akty[d.get("ELI") or f"DU/{f.parent.name}/{f.stem}"] = d
        for f in (self.kat / "lists").glob("DU_*.json"):
            try:
                rok = int(f.stem.split("_")[1])
                items = json.loads(f.read_text(encoding="utf-8")).get("items", [])
            except (OSError, ValueError, IndexError):
                continue
            self.pelne[rok] = {int(i["pos"]): i for i in items if "pos" in i}
        self.uchylenia = aktualnosc.indeks_uchylen(self.akty.values()) if na_dzien else {}
        self.tj_do_orig: dict[str, str] = {}
        for eli, d in self.akty.items():
            ref = d.get("references")
            if isinstance(ref, dict):
                for k, v in ref.items():
                    if k.lower().startswith("inf. o te"):
                        for x in v or []:
                            self.tj_do_orig.setdefault(x["id"], eli)
        self.kodeksy: dict[tuple, set] = {}
        self.po_dacie: dict[str, list[dict]] = {}
        rekordy = list(self.akty.values()) + [i for r in self.pelne.values() for i in r.values()]
        for rek in rekordy:
            if rek.get("type", "Ustawa") != "Ustawa" or not rek.get("announcementDate"):
                continue
            eli = rek.get("ELI") or f"DU/{rek.get('year')}/{rek.get('pos')}"
            lista = self.po_dacie.setdefault(rek["announcementDate"], [])
            if all(x["eli"] != eli for x in lista):
                lista.append({"eli": eli, "tytul": rek.get("title", "")})
                mk = KODEKS_TYTUL_RE.search(rek.get("title", ""))
                if mk:
                    self.kodeksy.setdefault(self._klucz(slowa(mk[1])), set()).add(eli)

    @staticmethod
    def _klucz(w: list[str]) -> tuple:
        return tuple(x[:4] for x in w)

    def rekord(self, eli: str) -> dict | None:
        m = ELI_RE.match(eli)
        if m and m[1] == "DU" and int(m[2]) in self.pelne:
            r = self.pelne[int(m[2])].get(int(m[3]))
            if r:
                return r
        return self.akty.get(eli)

    def z_dzu(self, tail: str, data_iso: str) -> tuple[str | None, str | None]:
        """Cel z nawiasu (Dz. U. ... poz. N) zaraz po tytule: (ELI, metoda) albo (None, None)."""
        m = DZU_RE.match(tail)
        if not m:
            return None, None
        poz, rok_d = int(m["poz"]), int(data_iso[:4])
        lata = [int(m["rok"])] if m["rok"] else [rok_d, rok_d + 1]
        for rok in lata:
            eli = f"DU/{rok}/{poz}"
            if eli in self.tj_do_orig:
                orig = self.tj_do_orig[eli]
                r = self.rekord(orig)
                if r is None or r.get("announcementDate") == data_iso:
                    return orig, "tj"
                continue
            r = self.rekord(eli)
            if r is not None:
                if r.get("type", "Ustawa") == "Ustawa" and r.get("announcementDate") == data_iso:
                    return eli, "dzu"
                continue
            if rok in self.pelne:
                continue  # rocznik pelny, a pozycji nie ma: cytat nie trafia w nic znanego
            if not m["tj"] and rok in (rok_d, rok_d + 1) and m["rok"]:
                return eli, "dzu"
        return None, None

    def z_kodeksu(self, nazwa: str) -> str | None:
        w = self._klucz(slowa(nazwa))
        for n in range(len(w), 0, -1):
            kand = self.kodeksy.get(w[:n])
            if kand:
                return next(iter(kand)) if len(kand) == 1 else None
        return None

    def status(self, eli: str) -> str:
        st = self._status_dzis(eli)
        if self.na_dzien and st == UCHYLONY:
            meta = self.rekord(eli) or {}
            uch = aktualnosc.data_uchylenia({"ELI": eli, **meta, **(self.akty.get(eli) or {})}, self.uchylenia)
            if uch and uch > self.na_dzien:
                return OBOWIAZUJACY  # uchylony pozniej niz na_dzien: na ten dzien odesłanie nie jest usterką
        return st

    def _status_dzis(self, eli: str) -> str:
        m = ELI_RE.match(eli)
        if not m or m[1] != "DU":
            return BRAK
        rok, poz = int(m[2]), int(m[3])
        if rok in self.pelne:
            i = self.pelne[rok].get(poz)
            return NIE_ISTNIEJE if i is None else status_z_pola(i.get("status"), i.get("inForce"))
        d = self.akty.get(eli)
        return status_z_pola(d.get("status"), d.get("inForce")) if d else BRAK

    def dopasuj(self, data_iso: str, ogon: str) -> str | None:
        """ELI aktu z tej daty, o ile jedno trafia w poczatek tytulu; inaczej None."""
        kand = self.po_dacie.get(data_iso, [])
        if not kand:
            return None
        w = slowa(ogon)
        if not w:
            return kand[0]["eli"] if len(kand) == 1 else None
        trafne = []
        for k in kand:
            t = ogon_tytulu(k["tytul"])
            n = min(5, len(w), len(t))
            if n and w[:n] == t[:n]:
                trafne.append(k["eli"])
        return trafne[0] if len(trafne) == 1 else None


def cytat(tekst: str, poz: int) -> str:
    return tekst[max(0, poz - 80):poz + 80]


def odeslania_zewnetrzne(sciezka: str, meta: Metadane) -> list[dict]:
    m = re.match(r"(\d{4})_(\d+)$", pathlib.Path(sciezka).stem)
    return z_wyniku(parse_act.parsuj(sciezka), meta, f"DU/{m[1]}/{m[2]}" if m else None)


def z_wyniku(w: dict, meta: Metadane, zrodlo: str | None = None) -> list[dict]:
    """Odeslania zewnetrzne wyniku parse_act.parsuj. `zrodlo` = ELI aktu zrodlowego (np. "DU/2008/1227").

    Odeslania po samej nazwie kodeksu ("Kodeksu karnego") wymagaja `zrodlo`: starszy akt odsyla wtedy do
    poprzedniego kodeksu (np. Kodeks karny z 1969 r. w tekstach sprzed 1997 r.), wiec przyjmujemy kodeks
    tylko, gdy jego rok <= rok aktu zrodlowego. Bez `zrodlo` takie odeslania sa pomijane."""
    rok_zr = int(zrodlo.split("/")[1]) if zrodlo and ELI_RE.match(zrodlo) else None
    nr = {j["id"]: i for i, j in enumerate(w["jednostki"])}
    linki: dict[str, list[str]] = {}
    for l in w["linki"]:
        linki.setdefault(l["z"], []).append(l["do"])
    wynik = []
    for j in w["jednostki"]:
        tekst, jid = j["tekst"], j["id"]
        wlasne = linki.get(jid, [])
        pokryte_poz = {d.rsplit("/", 1)[1] for d in wlasne}
        for dst in dict.fromkeys(wlasne):
            p = tekst.find("poz. " + dst.rsplit("/", 1)[1])
            wynik.append({"src": jid, "src_nr": nr[jid], "dst": dst, "sposob": "lexlink",
                          "cytat": cytat(tekst, p) if p >= 0 else czysc_cytat(
                              tekst[:160], ucieta_lewo=False, ucieta_prawo=len(tekst) > 160),
                          "tekst_pelny": tekst,
                          "status": meta.status(dst)})
        zajete = []
        dst_jednostki = set(wlasne)
        for m in DATA_RE.finditer(tekst):
            zajete.append((m.start(), m.end()))
            d_iso = iso(m["d"], m["m"], m["y"])
            dst, metoda = meta.z_dzu(tekst[m.end():m.end() + 200], d_iso)
            if not dst:
                dst, metoda = meta.dopasuj(d_iso, m["ogon"]), "data"
            if dst and dst in wlasne:
                continue
            nast = POZ_RE.search(tekst[m.end():m.end() + 120])
            if not dst and nast and nast[1] in pokryte_poz:
                continue
            if dst:
                dst_jednostki.add(dst)
            wynik.append({"src": jid, "src_nr": nr[jid], "dst": dst, "sposob": "tekst",
                          "metoda": metoda if dst else None,
                          "cytat": cytat(tekst, m.start() + 40),
                          "status": meta.status(dst) if dst else BRAK})
        for m in KODEKS_RE.finditer(tekst):
            if any(a <= m.start() < b for a, b in zajete):
                continue
            dst = meta.z_kodeksu(m[1]) if rok_zr else None
            if not dst or dst in dst_jednostki:
                continue
            if int(meta.rekord(dst)["announcementDate"][:4]) > rok_zr:
                continue
            dst_jednostki.add(dst)
            wynik.append({"src": jid, "src_nr": nr[jid], "dst": dst, "sposob": "tekst", "metoda": "kodeks",
                          "cytat": cytat(tekst, m.start()), "status": meta.status(dst)})
    return oznacz_niejednoznaczne(wynik)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("html")
    ap.add_argument("--dane")
    ap.add_argument("--out")
    aktualnosc.dodaj_flage(ap)
    a = ap.parse_args()
    wynik = odeslania_zewnetrzne(a.html, Metadane(a.dane, a.na_dzien))
    if a.out:
        pathlib.Path(a.out).write_text(json.dumps(wynik, ensure_ascii=False, indent=1), encoding="utf-8")
    print("odeslania zewn.:", len(wynik), dict(Counter(r["status"] for r in wynik)))


if __name__ == "__main__":
    main()
