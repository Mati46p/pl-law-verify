"""HTML aktu z ELI -> plaska lista jednostek redakcyjnych i odeslan (JSON).

Uzycie: python tools/parse_act.py samples/2024_1061.html [--out out.json]

Jednostka: element z klasa "unit unit_<rodzaj> pro-text". Pomijamy "pro-cite-text"
(cytowany tekst przepisow innych aktow, np. w ustawach zmieniajacych).
Odeslania:
  - zewnetrzne: <a class="pro-lexlink" href=".../eli/acts/DU/RRRR/POZ/...">
  - wewnetrzne: "art. 12 ust. 3 pkt 4" w tekscie bez wskazania innego aktu.
"""
import argparse
import html
import json
import re
from html.parser import HTMLParser

RODZAJE = {
    "arti": "art", "para": "ust", "pint": "pkt", "lett": "lit", "tire": "tiret",
    "book": "ksiega", "part": "czesc", "titl": "tytul", "chpt": "rozdzial",
    "bran": "dzial", "schp": "oddzial", "pass": "fragment",
}
# Ustep w artykule bywa oznaczony jako unit_pass ("arti_5-pass_1", naglowek "1."), nie unit_para:
# traktujemy go jak ustep (id "arti_5-para_1"). Fragmenty obwieszczenia (pass_ poza artykulem, np. KC)
# nie maja przodka arti_ i zostaja fragmentami.
USTEP_PASS_RE = re.compile(r"(arti_[^-]+)-pass_")
ELI_RE = re.compile(r"/eli/acts/(DU|MP)/(\d{4})/(\d+)")
# art. 12, art. 12a, art. 649^1 (indeks gorny zapisujemy jako ^), z opcjonalnym ust./§/pkt/lit.
REF_RE = re.compile(
    r"\bart\.\s*(?P<art>\d+[a-z]*(?:\^\d+)?)"
    r"(?:\s*(?:ust\.|§)\s*(?P<ust>\d+[a-z]*(?:\^\d+)?))?"
    r"(?:\s*pkt\s*(?P<pkt>\d+[a-z]*(?:\^\d+)?))?"
    r"(?:\s*lit\.\s*(?P<lit>[a-z]+))?"
    r"(?P<dalej>\s+(?:ustawy|ustawie|kodeksu|Kodeksu|rozporządzenia|ustawą)\b)?"
)

NUM = r"\d+[a-z]*(?:\^\d+)?"
NUM_RE = re.compile(NUM)
LISTA_RE = re.compile(
    rf"\bart\.\s*{NUM}(?P<reszta>(?:\s*(?:[-–]|,|\bi\b|\boraz\b|\blub\b)\s*{NUM}(?![\w^])(?![\s.]*(?:ust|pkt|lit|§)))+)"
    r"(?P<dalej>\s+(?:ustawy|ustawie|kodeksu|Kodeksu|rozporządzenia|ustawą)\b)?"
)


# Kontekst "inny akt": jednostka (albo nadrzedna) wskazuje akt zmieniany lub cytowany z Dz. U.
# ("W ustawie z dnia ... (Dz. U. ...) wprowadza sie zmiany:", "art. 5 ... ustawy z dnia ... (Dz. U.").
OBCY_KONTEKST_RE = re.compile(
    r"Dz\.\s*U\.|wprowadza\s+się\s+(?:następujące\s+)?zmiany|zmienia\s+się\s+następująco"
    r"|ulega\s+zmianie|w\s+brzmieniu\s*:", re.I)
# czynnosci nowelizacyjne w samej jednostce ("art. 69 otrzymuje brzmienie", "po art. 3e dodaje sie")
OBCY_CZYNNOSC_RE = re.compile(
    r"otrzymuj\w*\s+brzmienie|zastępuje\s+się|dodaje\s+się|wprowadza\s+się|w\s+brzmieniu\s*:", re.I)
# ref po "sankcje:" dotyczy aktu wskazanego wczesniej w jednostce
SANKCJE_RE = re.compile(r"otrzymuj\w*\s+(?:następujące\s+)?sankcj\w+\s*:", re.I)
DZU_RE = re.compile(r"Dz\.\s*U\.")
# ogon odeslania: wyliczenie numerow konczace sie wskazaniem aktu ("art. 117 § 2, art. 118 ustawy", "art. 124 tego kodeksu")
OGON_AKTU_RE = re.compile(
    r"^(?:[\s,;]|\bi\b|\boraz\b|\bodpowiednio\b|[-–]|\d+[a-z]*(?:\^\d+)?(?!\d)|\bart\.|\bust\.|\bpkt\b|\blit\.|§)*"
    r"\s(?:ustawy|ustawie|ustawą|kodeksu|rozporządzenia|dekretu|tego\s+kodeksu|tej\s+ustawy|w\s+brzmieniu\s+nadanym)\b")


def _obce_w_tekscie(tekst: str, m: re.Match, tylko_ogon: bool = False) -> bool:
    """Odeslanie, po ktorym w tym samym zdaniu pada wskazanie innego aktu albo ktore stoi po "otrzymuja sankcje:".

    tylko_ogon: sprawdza wylacznie wskazanie aktu po odeslaniu (fragmenty obwieszczenia, w ktorych
    "Dz. U." wystepuje w kazdym wierszu wykazu zmieniajacych ustaw)."""
    if tylko_ogon:
        return bool(OGON_AKTU_RE.match(tekst[m.end():m.end() + 700]))
    s = SANKCJE_RE.search(tekst)
    if s and s.start() < m.start():
        return True
    d = DZU_RE.search(tekst)
    if d and d.start() < m.start():
        return True  # "W ustawie z dnia ... (Dz. U. ...) w art. 40a:" - art. aktu zmienianego
    return bool(OGON_AKTU_RE.match(tekst[m.end():m.end() + 700]))


# Jednostka uchylona: caly jej tekst to numer + "(uchylony/uchylona/uchylone)", np. "Art. 5. (uchylony)",
# "§ 2. (uchylony)", "3) (uchylony)". Zwykle zdanie z "uchylenie"/"uchyla się" nie pasuje (kotwica na caly tekst).
UCHYLONA_RE = re.compile(
    r"^(?:Art\.\s*\S+?\.|§\s*\S+?\.|\S+?\)|[-–])?\s*\(\s*uchylon[aey]\s*\)\s*[;.,]?$", re.I)


def rodzice(jid: str) -> list[str]:
    """id nadrzednych jednostek wg prefiksow id ("chpt_I-arti_5-para_2" -> "chpt_I-arti_5", "chpt_I")."""
    czesci = jid.split("-")
    return ["-".join(czesci[:i]) for i in range(len(czesci) - 1, 0, -1)]


class Parser(HTMLParser):
    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.stos: list[dict | None] = []  # dla kazdego otwartego div: jednostka albo None
        self.cytat = 0                      # glebokosc wewnatrz pro-cite-text
        self.jednostki: list[dict] = []
        self.linki: list[dict] = []
        self.w_sup = False
        self.przypis = 0                    # glebokosc wewnatrz <a class="gloss-link">
        self.bez_id: list[str] = []         # jednostki bez atrybutu id (pomijane), z poczatkiem tekstu

    def biezaca(self) -> dict | None:
        for j in reversed(self.stos):
            if j is not None:
                return j
        return None

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        klasa = (a.get("class") or "").lower()
        if tag == "a" and "gloss-link" in klasa:
            self.przypis += 1  # odnosnik redakcyjny z tekstem przypisu, nie tresc przepisu
            return
        if self.przypis:
            if tag == "a":
                self.przypis += 1
            return
        if tag == "sup":
            self.w_sup = True
            self._tekst("^")
        if tag == "a" and "pro-lexlink" in klasa and not self.cytat:
            m = ELI_RE.search(a.get("href") or "")
            j = self.biezaca()
            if m and j:
                self.linki.append({"z": j["id"], "do": f"{m[1]}/{m[2]}/{m[3]}"})
        if tag != "div":
            return
        jednostka = None
        if "pro-cite-text" in klasa or "cite-box" in klasa:
            self.cytat += 1
            self.stos.append({"_cytat": True})
            return
        m = re.match(r"unit unit_(\w+) pro-text", klasa)
        if m and not self.cytat and not a.get("id"):
            self.bez_id.append(m[1])
        if m and not self.cytat and a.get("id"):
            rodzaj = RODZAJE.get(m[1], m[1])
            jid = USTEP_PASS_RE.sub(r"\g<1>-para_", a["id"])  # ustep w artykule zapisany jako pass_
            if m[1] == "pass" and jid != a["id"]:
                rodzaj = "ust"
            jednostka = {"id": jid, "rodzaj": rodzaj, "tekst": ""}
            self.jednostki.append(jednostka)
        self.stos.append(jednostka)

    def handle_endtag(self, tag):
        if self.przypis:
            if tag == "a":
                self.przypis -= 1
            return
        if tag == "sup":
            self.w_sup = False
        if tag != "div" or not self.stos:
            return
        j = self.stos.pop()
        if isinstance(j, dict) and j.get("_cytat"):
            self.cytat -= 1

    def handle_data(self, data):
        if not self.cytat and not self.przypis:
            self._tekst(data)

    def _tekst(self, s: str) -> None:
        j = self.biezaca()
        if j is not None and not j.get("_cytat"):
            j["tekst"] += s


def normalizuj(t: str) -> str:
    t = html.unescape(t).replace("\xa0", " ")
    t = re.sub(r"\^\s+", "^", t)
    return re.sub(r"\s+", " ", t).strip()


ART_NUM_RE = re.compile(r"Art\.\s*(\d|[IVXLC]+)", re.I)
PAR_NUM_RE = re.compile(r"(\d+[a-z]*(?:\^\d+)?|§\s*\d)")


def _cytat(tekst: str, poz: int = 0) -> str:
    return tekst[max(0, poz - 80):poz + 80]


def usterki_zrodla(p: Parser, jednostki: list[dict]) -> list[dict]:
    """Problemy tekstu zrodlowego (nie bledy parsera): zwracane, nie rzucane."""
    u = []
    if not jednostki:
        u.append({"rodzaj": "brak_tekstu", "id_html": "", "cytat": "akt bez jednostek (np. tylko skan PDF)"})
    for rodzaj in p.bez_id:
        u.append({"rodzaj": "jednostka_bez_id", "id_html": "", "cytat": f"unit_{rodzaj}"})
    widziane: set[str] = set()
    for j in jednostki:
        if j["id"] in widziane:
            u.append({"rodzaj": "id_zdublowany", "id_html": j["id"], "cytat": _cytat(j["tekst"])})
        widziane.add(j["id"])
        if j["rodzaj"] == "art" and not ART_NUM_RE.match(j["tekst"]):
            u.append({"rodzaj": "art_bez_numeru", "id_html": j["id"], "cytat": _cytat(j["tekst"])})
        elif j["rodzaj"] == "pkt" and j["tekst"] and not PAR_NUM_RE.match(j["tekst"]):
            u.append({"rodzaj": "pkt_bez_numeru", "id_html": j["id"], "cytat": _cytat(j["tekst"])})
    return u


def parsuj(sciezka: str) -> dict:
    p = Parser()
    with open(sciezka, encoding="utf-8", errors="replace") as f:
        p.feed(f.read())
    p.close()
    jednostki = []
    odeslania = []
    obce = []   # odeslania do przepisow INNEGO aktu (zmienianego/cytowanego): zewnetrzne, nie wewnetrzne
    teksty = {j["id"]: normalizuj(j["tekst"]) for j in p.jednostki}
    linkuje = {}
    for l in p.linki:
        linkuje.setdefault(l["z"], []).append(l["do"])

    def kontekst_obcy(jid: str) -> tuple[bool, str | None]:
        """(czy jednostka dotyczy innego aktu, ELI z lexlinku jednostki albo najblizszego rodzica).

        Wlasny tekst jednostki rozstrzyga tylko czynnosc nowelizacyjna ("otrzymuje brzmienie");
        samo "Dz. U." we wlasnym tekscie nie wystarcza (np. wykaz aktow, ktorych tekst
        jednolity nie obejmuje). Rodzice: Dz. U., lexlink albo "wprowadza sie zmiany".
        """
        rodzice_id = rodzice(jid)
        cel = next((linkuje[x][0] for x in [jid] + rodzice_id if x in linkuje), None)
        obcy = bool(OBCY_CZYNNOSC_RE.search(teksty.get(jid, "")))
        obcy = obcy or any(x in linkuje or OBCY_KONTEKST_RE.search(teksty.get(x, "")) for x in rodzice_id)
        return obcy, cel

    for j in p.jednostki:
        tekst = teksty[j["id"]]
        jednostki.append({"id": j["id"], "rodzaj": j["rodzaj"], "tekst": tekst,
                          "uchylona": bool(UCHYLONA_RE.match(tekst))})
        if j["rodzaj"] not in ("art", "ust", "pkt", "lit", "tiret"):
            continue  # naglowki (np. "Tytul IV (zawierajacy art. 397-404 - uchylony)") to opis, nie odeslanie
        obcy, cel = kontekst_obcy(j["id"])
        cel_lista = odeslania if not obcy else obce

        def dodaj(rekord: dict) -> None:
            if obcy:
                rekord["cel"] = cel
            cel_lista.append(rekord)

        for m in REF_RE.finditer(tekst):
            if m["dalej"]:
                continue  # odeslanie do innego aktu; cel bierzemy z pro-lexlink
            # fragmenty obwieszczenia (pass_): tylko wskazanie aktu po odeslaniu ("art. 16 i art. 26 ustawy z dnia ...")
            if _obce_w_tekscie(tekst, m, tylko_ogon=j["id"].startswith("pass_")):
                obce.append({"z": j["id"], "art": m["art"], "ust": m["ust"], "pkt": m["pkt"], "lit": m["lit"],
                              "tekst": m[0].strip(), "cel": cel})
                continue
            dodaj({
                "z": j["id"],
                "art": m["art"], "ust": m["ust"], "pkt": m["pkt"], "lit": m["lit"],
                "tekst": m[0].strip(),
            })
        # kolejne artykuly z wyliczen i zakresow: "art. 5 i 6", "art. 415-417", "art. 1, 3 oraz 7"
        for m in LISTA_RE.finditer(tekst):
            if m["dalej"] or _obce_w_tekscie(tekst, m, tylko_ogon=j["id"].startswith("pass_")):
                continue
            for n in NUM_RE.findall(m["reszta"]):
                dodaj({"z": j["id"], "art": n, "ust": None, "pkt": None, "lit": None,
                       "tekst": f"art. {n} (z: {m[0].strip()})"})
    return {"jednostki": jednostki, "odeslania": odeslania, "odeslania_obce": obce, "linki": p.linki,
            "usterki_zrodla": usterki_zrodla(p, jednostki)}


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("html")
    ap.add_argument("--out")
    a = ap.parse_args()
    wynik = parsuj(a.html)
    if a.out:
        open(a.out, "w", encoding="utf-8").write(json.dumps(wynik, ensure_ascii=False, indent=1))
    print("jednostki:", len(wynik["jednostki"]), "odeslania wewn.:", len(wynik["odeslania"]),
          "obce:", len(wynik["odeslania_obce"]),
          "linki zewn.:", len(wynik["linki"]),
          "usterki zrodla:", len(wynik["usterki_zrodla"]))


if __name__ == "__main__":
    main()
