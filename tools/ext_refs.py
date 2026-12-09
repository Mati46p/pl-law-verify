"""Odeslania zewnetrzne aktu (do innych aktow) i status ich celu.

Uzycie: python tools/ext_refs.py plik.html [--dane KATALOG_DATA] [--out ext.json]

Zrodla odesłań (pole "sposob"):
  - "lexlink": <a class="pro-lexlink" href=".../eli/acts/DU/RRRR/POZ"> (zbiera parse_act.py),
  - "tekst": "ustawy z dnia D miesiaca RRRR r. o ..." dopasowane do metadanych po dacie
    (pole announcementDate) i poczatku tytulu; brak jednoznacznego dopasowania => dst = null.
    Odeslanie tekstowe pomijamy, gdy ten sam cel (albo ta sama pozycja "poz. N") ma lexlink
    w tej samej jednostce.

Dane (--dane, env PLLAW_DANE, ./data, ~/lean-pl-law/data; wybierany katalog z najwieksza liczba metadanych):
  - data/acts/RRRR/POZ.json – metadane ustaw (fetch_acts.py zapisuje TYLKO akty w mocy),
  - data/lists/DU_RRRR.json – pelna lista rocznika, wszystkie statusy (jesli pobrana).

Status celu:
  obowiazujacy  – status "obowiazujacy" / "akt posiada tekst jednolity" albo inForce = IN_FORCE,
  uchylony      – status "uchylony", "wygasniecie aktu", "nieobowiazujacy" albo inForce inne niz IN_FORCE,
  brak_w_danych – nie wiadomo: brak pozycji w metadanych, a rocznik nie ma pelnej listy
                  (w data/acts sa tylko akty w mocy, wiec brak pliku nie dowodzi, ze aktu nie ma),
                  tez nierozpoznany status i adresy spoza DU,
  nie_istnieje  – rocznik ma pelna liste (data/lists/DU_RRRR.json), a pozycji w niej nie ma.
"""
import argparse
import json
import os
import pathlib
import re
import sys
from collections import Counter

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import parse_act  # noqa: E402

MIESIACE = {
    "stycznia": 1, "lutego": 2, "marca": 3, "kwietnia": 4, "maja": 5, "czerwca": 6,
    "lipca": 7, "sierpnia": 8, "września": 9, "października": 10, "listopada": 11, "grudnia": 12,
    # mianownik, spotykany w starych tekstach
    "styczeń": 1, "luty": 2, "marzec": 3, "kwiecień": 4, "maj": 5, "czerwiec": 6, "lipiec": 7,
    "sierpień": 8, "wrzesień": 9, "październik": 10, "listopad": 11, "grudzień": 12,
}
_M = "|".join(sorted(MIESIACE, key=len, reverse=True))
DATA_RE = re.compile(
    rf"\b(?P<rodz>ustaw\w*)\s+z\s+dnia\s+(?P<d>\d{{1,2}})\s+(?P<m>{_M})\s+(?P<y>\d{{4}})"
    r"(?:\s*r\.?)?(?P<ogon>[^()\n;]{0,160})",
    re.I,
)
POZ_RE = re.compile(r"poz\.\s*(\d+)")
ELI_RE = re.compile(r"^(DU|MP)/(\d{4})/(\d+)$")

OBOWIAZUJACY, UCHYLONY, BRAK, NIE_ISTNIEJE = "obowiazujacy", "uchylony", "brak_w_danych", "nie_istnieje"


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
    kand = [pathlib.Path(__file__).resolve().parent.parent / "data", pathlib.Path.home() / "lean-pl-law" / "data"]
    return max(kand, key=lambda k: len(list((k / "acts").glob("*/*.json"))) if (k / "acts").exists() else -1)


class Metadane:
    """Metadane aktow: ELI -> rekord; pelne listy rocznikow, jesli sa; indeks po dacie."""

    def __init__(self, katalog: str | None = None) -> None:
        self.kat = _katalog_danych(katalog)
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
        self.po_dacie: dict[str, list[dict]] = {}
        rekordy = list(self.akty.values()) + [i for r in self.pelne.values() for i in r.values()]
        for rek in rekordy:
            if rek.get("type", "Ustawa") != "Ustawa" or not rek.get("announcementDate"):
                continue
            eli = rek.get("ELI") or f"DU/{rek.get('year')}/{rek.get('pos')}"
            lista = self.po_dacie.setdefault(rek["announcementDate"], [])
            if all(x["eli"] != eli for x in lista):
                lista.append({"eli": eli, "tytul": rek.get("title", "")})

    def status(self, eli: str) -> str:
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
    return z_wyniku(parse_act.parsuj(sciezka), meta)


def z_wyniku(w: dict, meta: Metadane) -> list[dict]:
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
                          "cytat": cytat(tekst, p) if p >= 0 else tekst[:160],
                          "status": meta.status(dst)})
        for m in DATA_RE.finditer(tekst):
            dst = meta.dopasuj(iso(m["d"], m["m"], m["y"]), m["ogon"])
            if dst and dst in wlasne:
                continue
            nast = POZ_RE.search(tekst[m.end():m.end() + 120])
            if not dst and nast and nast[1] in pokryte_poz:
                continue
            wynik.append({"src": jid, "src_nr": nr[jid], "dst": dst, "sposob": "tekst",
                          "cytat": cytat(tekst, m.start() + 40),
                          "status": meta.status(dst) if dst else BRAK})
    return wynik


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("html")
    ap.add_argument("--dane")
    ap.add_argument("--out")
    a = ap.parse_args()
    wynik = odeslania_zewnetrzne(a.html, Metadane(a.dane))
    if a.out:
        pathlib.Path(a.out).write_text(json.dumps(wynik, ensure_ascii=False, indent=1), encoding="utf-8")
    print("odeslania zewn.:", len(wynik), dict(Counter(r["status"] for r in wynik)))


if __name__ == "__main__":
    main()
