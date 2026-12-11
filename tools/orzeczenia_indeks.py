"""Wspolny indeks orzeczen: SAOS + overthelex/pl-court-decisions + JuDDGES/pl-court-graph (Refs #45).

Wynik: <dane>/orzeczenia/indeks.parquet (bez pyarrow: indeks.jsonl.gz), jeden wiersz = jedno orzeczenie
po deduplikacji. Kolumny: id (pierwsze zrodlo, "zrodlo:id"), zrodla[], sygnatura, sygnatura_norm, sad,
data, odeslania[], odeslania_zrodlo ("pole" | "regex" | "pole+regex" | "brak").

Klucz deduplikacji: znormalizowana sygnatura + data + sad. Sad liczy sie tylko, gdy znany po obu stronach
(overthelex/saos nie ma nazwy sadu): nieznany sad scala tylko przy dokladnie jednym znanym sadzie pod kluczem.
Rekordy bez sygnatury (NSA i czesc "court-raw" w overthelex) maja klucz z daty i jednolitego hasha tresci; bez daty
albo bez tresci rekord jest unikalny i nie scala sie.
Zrodla w kolejnosci pierwszenstwa: SAOS (pola strukturalne) > JuDDGES > overthelex. Przetwarzanie strumieniowe:
w pamieci tylko klucze, teksty nie sa trzymane.

Uzycie: python tools/orzeczenia_indeks.py [--dane KATALOG] [--limit N na zrodlo] [--zrodla saos,juddges,overthelex]
"""
import argparse
import gzip
import hashlib
import json
import os
import pathlib
import re
import sys
import time
import unicodedata

ROOT = pathlib.Path(__file__).resolve().parent.parent
ZRODLA = ("saos", "juddges", "overthelex")
BATCH = 50000
MAX_ODESLAN = 200

# ---------- normalizacja ----------


def zloz(s):
    return unicodedata.normalize("NFKC", s or "").replace("\xa0", " ")


def norm_sygnatura(s):
    """'ii k 336/2017 ' -> 'II K 336/17'; spacje wokol '/' i '-' usuniete, rok 4-cyfrowy skrocony."""
    s = zloz(s).strip().upper().rstrip(".,;:")
    s = re.sub(r"\s+", " ", s)
    s = re.sub(r"\s*([/-])\s*", r"\1", s)
    s = re.sub(r"/(?:19|20)(\d\d)$", r"/\1", s)
    return s


def norm_sad(s):
    s = unicodedata.normalize("NFKD", zloz(s).lower())
    s = "".join(c for c in s if not unicodedata.combining(c)).replace("ł", "l")
    return re.sub(r"[^a-z0-9]+", " ", s).strip()


def norm_data(s):
    m = re.match(r"\d{4}-\d\d-\d\d", s or "")
    return m.group(0) if m else ""


TAG = re.compile(r"<[^>]+>")


def hash_tresci(tekst):
    """Jednolity hash poczatku tresci: bez znacznikow HTML, male litery, spacje zwiniete, pierwsze 3000 znakow.
    Pusta tresc -> "" (taki rekord nigdy sie nie scala po tresci)."""
    t = re.sub(r"\s+", " ", TAG.sub(" ", zloz((tekst or "")[:20000])).lower()).strip()[:3000]
    return hashlib.blake2b(t.encode("utf-8", "replace"), digest_size=8).hexdigest() if t else ""


# ---------- odeslania do aktow ----------

DZU = re.compile(r"Dz\.\s?U\.(?:\s*z)?\s*(\d{4})\s*r?\.?,?\s*(?:Nr\s*\d+,?\s*)?poz\.?\s*(\d+)")
DZU2 = re.compile(r"Dz\.\s?U\.\s*Nr\s*\d+,?\s*poz\.?\s*(\d+)\s*(?:z|ze)\s*(\d{4})")
KODEKSY = ("kpc", "kpk", "kro", "kpa", "ksh", "kkw", "kks", "ppsa", "kc", "kk", "kp", "kw", "op")
LITERA = "a-ząćęłńóśźż"


def _abbr_re(a):
    return r"\.?\s?".join(a) + r"\.?"


ART = re.compile(
    r"art\.\s*(\d+[a-z]?(?:\s*[-–]\s*\d+[a-z]?)?)"
    r"(?:\s*(?:§|ust\.|pkt|lit\.)\s*\d+[a-z]?)*\s+(" + "|".join(_abbr_re(a) for a in KODEKSY) + r")(?![" + LITERA + "])",
    re.I,
)


def odeslania_z_tekstu(tekst):
    """Regex: 'Dz.U. 2020 poz. 1740' i 'art. 415 KC' (skrot kodeksu bez kropek, wielkimi)."""
    if not tekst:
        return []
    out = set()
    for y, p in DZU.findall(tekst):
        out.add(f"Dz.U. {y} poz. {p}")
    for p, y in DZU2.findall(tekst):
        out.add(f"Dz.U. {y} poz. {p}")
    for nr, ab in ART.findall(tekst):
        out.add("art. " + re.sub(r"\s*", "", nr) + " " + re.sub(r"[.\s]", "", ab).upper())
    return sorted(out)[:MAX_ODESLAN]


def odeslania_saos(d):
    out = set()
    for r in d.get("referencedRegulations") or []:
        if r.get("journalYear") and r.get("journalEntry"):
            out.add(f"Dz.U. {r['journalYear']} poz. {r['journalEntry']}")
    for b in d.get("legalBases") or []:
        if isinstance(b, str) and b.strip():
            out.add(re.sub(r"\s+", " ", b.strip()))
    return sorted(out)[:MAX_ODESLAN]


ISAP = re.compile(r"^W(DU|MP)(\d{4})(\d{3})(\d{4})$")


def odeslanie_isap(isap_id):
    m = ISAP.match(isap_id or "")
    if not m:
        return None
    return f"{'Dz.U.' if m.group(1) == 'DU' else 'M.P.'} {m.group(2)} poz. {int(m.group(4))}"


SYGN_W_TEKSCIE = re.compile(r"Sygn\.?\s*akt\.?:?\s*([IVXLC]+\s+[A-Za-z]{1,6}(?:/[A-Za-z]{1,4})?\s*\d+/\d{2,4})")
SYGN_LUZNA = re.compile(r"\b([IVX]{1,4}\s+[A-Z][A-Za-z]{0,5}(?:/[A-Za-z]{1,4})?\s+\d{1,5}/\d{2,4})\b")


def sygnatura_z_tekstu(tekst):
    """Sygnatura z naglowka tekstu, gdy zbior nie ma pola case_number."""
    glowa = zloz((tekst or "")[:3000])
    m = SYGN_W_TEKSCIE.search(glowa) or SYGN_LUZNA.search(glowa)
    return m.group(1) if m else ""


# ---------- czytniki zrodel: dict(id, sygnatura, sad, data, odeslania, odeslania_zrodlo, tekst) ----------


def slownik_sadow(saos):
    """division.id -> nazwa sadu powszechnego (SN i inne ustala sie po courtType)."""
    div = {}
    try:
        for c in json.loads((saos / "commonCourts.json").read_text(encoding="utf-8")):
            for dv in c.get("divisions", []):
                div[dv["id"]] = c["name"]
    except OSError:
        pass
    return div


SAD_PO_TYPIE = {
    "SUPREME": "Sad Najwyzszy",
    "CONSTITUTIONAL_TRIBUNAL": "Trybunal Konstytucyjny",
    "NATIONAL_APPEAL_CHAMBER": "Krajowa Izba Odwolawcza",
}


def czytaj_saos(dane, limit):
    saos = dane / "saos"
    div = slownik_sadow(saos)
    n = 0
    for p in sorted((saos / "judgments").glob("page_*.jsonl.gz")):
        with gzip.open(p, "rt", encoding="utf-8") as f:
            for linia in f:
                d = json.loads(linia)
                cc = d.get("courtCases") or [{}]
                sad = SAD_PO_TYPIE.get(d.get("courtType")) or div.get((d.get("division") or {}).get("id"), "")
                od = odeslania_saos(d)
                z = "pole"
                if not od:
                    od, z = odeslania_z_tekstu(d.get("textContent")), "regex"
                yield {"id": f"saos:{d['id']}", "sygnatura": cc[0].get("caseNumber", ""), "sad": sad,
                       "data": d.get("judgmentDate") or "", "odeslania": od, "odeslania_zrodlo": z if od else "brak",
                       "tresc_hash": hash_tresci(d.get("textContent"))}
                n += 1
                if limit and n >= limit:
                    return


def czytaj_juddges(dane, limit):
    f = dane / "hf_orzeczenia" / "JuDDGES__pl-court-graph" / "data" / "judgment_graph.json"
    if not f.is_file():
        return
    g = json.loads(f.read_text(encoding="utf-8"))
    nodes = g["nodes"]
    baza = {n["id"]: odeslanie_isap(n.get("isap_id")) for n in nodes if n.get("node_type") == "legal_base"}
    odw = {}
    for l in g["links"]:
        a, b = l["source"], l["target"]
        if b in baza:
            odw.setdefault(a, []).append(baza[b])
        elif a in baza:
            odw.setdefault(b, []).append(baza[a])
    del g
    n = 0
    for nd in nodes:
        if nd.get("node_type") != "judgment":
            continue
        od = sorted({x for x in odw.get(nd["id"], []) if x})[:MAX_ODESLAN]
        yield {"id": f"juddges:{nd['_id']}", "sygnatura": nd.get("signature") or "", "sad": nd.get("court_name") or "",
               "data": nd.get("date") or "", "odeslania": od, "odeslania_zrodlo": "pole" if od else "brak", "tresc_hash": ""}
        n += 1
        if limit and n >= limit:
            return


def _plik_overthelex(args):
    """Worker: jedna grupa wierszy pliku parquet -> lista rekordow (zamiast tekstu: hash jego poczatku)."""
    import pyarrow.parquet as pq

    sciezka, grupa, limit = args
    kol = ["id", "case_number", "court_name", "decision_date", "legal_bases", "full_text"]
    out = []
    pf = pq.ParquetFile(sciezka)
    for b in pf.read_row_group(grupa, columns=kol).to_batches(max_chunksize=1000):
        for r in b.to_pylist():
            tekst = r["full_text"] or ""
            lb = [x.strip() for x in (r["legal_bases"] or []) if x and x.strip()]
            od, z = (sorted(set(lb))[:MAX_ODESLAN], "pole") if lb else (odeslania_z_tekstu(tekst), "regex")
            out.append({"id": f"overthelex:{r['id']}", "sygnatura": r["case_number"] or sygnatura_z_tekstu(tekst),
                        "sad": r["court_name"] or "", "data": r["decision_date"] or "", "odeslania": od,
                        "odeslania_zrodlo": z if od else "brak", "tresc_hash": hash_tresci(tekst)})
            if limit and len(out) >= limit:
                return out
    return out


def czytaj_overthelex(dane, limit, procesy=4):
    """Pliki parquet w puli procesow (regexy to wasko gardlo); wyniki w kolejnosci plikow."""
    kat = dane / "hf_orzeczenia" / "overthelex__pl-court-decisions" / "data"
    import pyarrow.parquet as pq

    pliki = []
    for p in sorted(kat.glob("*.parquet")):
        pliki += [(str(p), g, limit) for g in range(pq.ParquetFile(p).num_row_groups)]
    n = 0
    if procesy <= 1:
        wyniki = map(_plik_overthelex, pliki)
        pula = None
    else:
        import multiprocessing as mp

        pula = mp.Pool(procesy)
        okno = procesy * 2  # stala liczba zadan w locie: wyniki nie kolejkuja sie bez limitu

        def wyniki_okien():
            for i in range(0, len(pliki), okno):
                yield from pula.imap(_plik_overthelex, pliki[i:i + okno])

        wyniki = wyniki_okien()
    try:
        for lista in wyniki:
            for r in lista:
                yield r
                n += 1
                if limit and n >= limit:
                    return
    finally:
        if pula:
            pula.terminate()


CZYTNIKI = {"saos": czytaj_saos, "juddges": czytaj_juddges, "overthelex": czytaj_overthelex}

# ---------- dedup ----------


class Dedup:
    """Klucz -> lista (sad_norm, nr_wiersza).

    Klucz: sygnatura|data albo, bez sygnatury, #data|hash tresci. Pusta data, pusty hash i brak sygnatury z trescia
    = rekord unikalny, nigdy nie scala sie. Ten sam sad (znany) scala zawsze. Sad nieznany po jednej stronie scala
    tylko, gdy pod kluczem jest dokladnie jeden znany sad (albo jeden wpis bez sadu); przy dwoch i wiecej zostaje osobno."""

    def __init__(self):
        self.klucze = {}
        self.maska = bytearray()  # bity zrodel per wiersz

    @staticmethod
    def klucz(sygn_norm, data, tresc_hash):
        if not data:
            return None
        if sygn_norm:
            return sygn_norm + "|" + data
        return "#" + data + "|" + tresc_hash if tresc_hash else None

    def dodaj(self, sygn_norm, data, sad_norm, tresc_hash, bit):
        """Zwraca (nr wiersza, czy_nowy)."""
        k = self.klucz(sygn_norm, data, tresc_hash)
        lista = self.klucze.get(k) if k else None
        if lista:
            cel = None
            if sad_norm:
                cel = next((i for i, (s, _) in enumerate(lista) if s == sad_norm), None)
                if cel is None and len(lista) == 1 and not lista[0][0]:
                    cel = 0
            else:
                znane = {s for s, _ in lista if s}
                if len(znane) == 1:
                    cel = next(i for i, (s, _) in enumerate(lista) if s)
                elif not znane and len(lista) == 1:
                    cel = 0
            if cel is not None:
                nr = lista[cel][1]
                self.maska[nr] |= bit
                if sad_norm and not lista[cel][0]:
                    lista[cel] = (sad_norm, nr)
                return nr, False
        nr = len(self.maska)
        self.maska.append(bit)
        if k:
            self.klucze.setdefault(k, []).append((sad_norm, nr))
        return nr, True


def zrodla_z_maski(m):
    return [z for i, z in enumerate(ZRODLA) if m & (1 << i)]


def zbuduj(dane, out, zrodla, limit, log=print):
    """Jedno przejscie po zrodlach; wiersze ida do pliku tymczasowego, potem dopisanie zrodel z maski bitowej."""
    out.parent.mkdir(parents=True, exist_ok=True)
    try:
        import pyarrow as pa
        import pyarrow.parquet as pq
    except ImportError:
        pa = pq = None
    dd = Dedup()
    extra, pole = {}, bytearray()  # odeslania z duplikatow (nr wiersza -> zbior) i flagi pochodzenia per wiersz
    wiersze, statystyki = [], {}
    tmp = out.with_suffix(".tmp")
    schema = None
    if pq:
        schema = pa.schema([("id", pa.string()), ("sygnatura", pa.string()), ("sygnatura_norm", pa.string()),
                            ("sad", pa.string()), ("data", pa.string()),
                            ("odeslania", pa.list_(pa.string())), ("odeslania_zrodlo", pa.string())])
        w = pq.ParquetWriter(tmp, schema, compression="zstd")
    else:
        w = gzip.open(tmp, "wt", encoding="utf-8")

    def zrzut():
        nonlocal wiersze
        if not wiersze:
            return
        if pq:
            w.write_table(pa.Table.from_pylist(wiersze, schema=schema))
        else:
            for r in wiersze:
                w.write(json.dumps(r, ensure_ascii=False) + "\n")
        wiersze = []

    t0 = time.time()
    for nazwa in zrodla:
        bit = 1 << ZRODLA.index(nazwa)
        st = {"rekordow": 0, "nowych": 0, "z_odeslaniami": 0, "z_sygnatura": 0}
        for r in CZYTNIKI[nazwa](dane, limit):
            sn = norm_sygnatura(r["sygnatura"])
            data = norm_data(r["data"])
            nr, nowy = dd.dodaj(sn, data, norm_sad(r["sad"]), r["tresc_hash"], bit)
            st["rekordow"] += 1
            st["z_sygnatura"] += bool(sn)
            st["z_odeslaniami"] += bool(r["odeslania"])
            if not nowy:
                if r["odeslania"]:
                    extra.setdefault(nr, set()).update(sys.intern(x) for x in r["odeslania"])
                pole[nr] |= flaga_zrodla(r)
            else:
                pole.append(flaga_zrodla(r))
                st["nowych"] += 1
                wiersze.append({"id": r["id"], "sygnatura": r["sygnatura"] or "", "sygnatura_norm": sn,
                                "sad": r["sad"], "data": data or (r["data"] or ""), "odeslania": r["odeslania"],
                                "odeslania_zrodlo": r["odeslania_zrodlo"]})
                if len(wiersze) >= BATCH:
                    zrzut()
            if st["rekordow"] % 200000 == 0:
                log(f"{nazwa}: {st['rekordow']} rekordow, {time.time() - t0:.0f}s")
        statystyki[nazwa] = st
        log(f"{nazwa}: {st}")
    zrzut()
    w.close()
    dd.klucze = None
    zapisz_final(tmp, out, dd.maska, pq, pa, extra, pole)
    return statystyki, len(dd.maska)


def flaga_zrodla(r):
    """Bit 1 = odeslania z pola zbioru, bit 2 = z regexu (tylko gdy rekord ma jakiekolwiek odeslania)."""
    if not r["odeslania"]:
        return 0
    return 1 if r["odeslania_zrodlo"] == "pole" else 2


NAZWY_FLAG = {0: "brak", 1: "pole", 2: "regex", 3: "pole+regex"}


def scal_odeslania(r, dodatkowe, flagi):
    """Unia odeslan wiersza i duplikatow; odeslania_zrodlo wg pochodzenia: pole, regex, pole+regex albo brak."""
    if dodatkowe:
        r["odeslania"] = sorted(set(r["odeslania"]) | dodatkowe)[:MAX_ODESLAN]
    r["odeslania_zrodlo"] = NAZWY_FLAG[flagi] if r["odeslania"] else "brak"


def zapisz_final(tmp, out, maska, pq, pa, extra=None, pole=None):
    """Dopisuje zrodla[] (maska bitowa), scala odeslania z duplikatow i zastepuje plik tymczasowy."""
    extra, pole = extra or {}, pole or bytearray(len(maska))
    nr = 0
    if pq:
        pf = pq.ParquetFile(tmp)
        schema = pf.schema_arrow.insert(1, pa.field("zrodla", pa.list_(pa.string())))
        with pq.ParquetWriter(out, schema, compression="zstd") as w:
            for b in pf.iter_batches(batch_size=BATCH):
                z = [zrodla_z_maski(maska[nr + i]) for i in range(b.num_rows)]
                wiersze = pa.Table.from_batches([b]).to_pylist()
                for i, r in enumerate(wiersze):
                    scal_odeslania(r, extra.get(nr + i), pole[nr + i])
                nr += b.num_rows
                t = pa.Table.from_pylist(wiersze, schema=pf.schema_arrow)
                t = t.add_column(1, "zrodla", pa.array(z, pa.list_(pa.string())))
                w.write_table(t)
        pf = None
    else:
        with gzip.open(tmp, "rt", encoding="utf-8") as f, gzip.open(out, "wt", encoding="utf-8") as g:
            for linia in f:
                r = json.loads(linia)
                r["zrodla"] = zrodla_z_maski(maska[nr])
                scal_odeslania(r, extra.get(nr), pole[nr])
                nr += 1
                g.write(json.dumps(r, ensure_ascii=False) + "\n")
    tmp.unlink()


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--dane", default=os.environ.get("LEAN_PL_LAW_DATA") or str(ROOT / "data"))
    ap.add_argument("--limit", type=int, default=0, help="maks. rekordow z kazdego zrodla (0 = wszystkie)")
    ap.add_argument("--zrodla", default=",".join(ZRODLA))
    ap.add_argument("--out", help="plik wynikowy (domyslnie <dane>/orzeczenia/indeks.parquet)")
    a = ap.parse_args(argv)
    dane = pathlib.Path(a.dane)
    try:
        import pyarrow  # noqa: F401
        nazwa = "indeks.parquet"
    except ImportError:
        nazwa = "indeks.jsonl.gz"
    out = pathlib.Path(a.out) if a.out else dane / "orzeczenia" / nazwa
    zrodla = [z for z in a.zrodla.split(",") if z]
    st, n = zbuduj(dane, out, zrodla, a.limit, log=lambda s: print(s, flush=True))
    suma = sum(s["rekordow"] for s in st.values())
    print(f"razem rekordow {suma}, po deduplikacji {n}, plik {out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
