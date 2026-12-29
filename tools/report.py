"""Raport HTML z wynikow przebiegu: jeden samodzielny plik results/report.html.

Uzycie: python tools/report.py [--results results] [--out results/report.html]
Wejscia (kazde opcjonalne): faults.json, werdykty_usterek.json, norm_candidates.json, diagnostics.json, ext_faults.json, graph.json, meta.json.
"""
import argparse
import html
import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent

CSS = """
:root{--bg:#fafaf7;--fg:#1d1d1b;--muted:#6a6a64;--card:#fff;--line:#dcdcd4;--accent:#1f5fae;--bad:#b3261e;--warn:#9a6700;--ok:#1a7f37;--head:#eeeee7}
@media (prefers-color-scheme:dark){:root{--bg:#141413;--fg:#ecece6;--muted:#a0a09a;--card:#1d1d1b;--line:#3a3a36;--accent:#7db0ff;--bad:#ff8a80;--warn:#e3b341;--ok:#56d364;--head:#262624}}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--fg);font:16px/1.5 system-ui,-apple-system,"Segoe UI",sans-serif}
main{max-width:1100px;margin:0 auto;padding:16px}
h1{font-size:1.6rem;margin:.5em 0}h2{font-size:1.2rem;margin:1.6em 0 .5em;border-bottom:1px solid var(--line);padding-bottom:.2em}
.cards{display:grid;grid-template-columns:repeat(auto-fill,minmax(150px,1fr));gap:10px}
.card{background:var(--card);border:1px solid var(--line);border-radius:8px;padding:10px 12px}
.card b{display:block;font-size:1.5rem;color:var(--accent)}.card span{color:var(--muted);font-size:.85rem}
.bad b{color:var(--bad)}
.wrap{overflow-x:auto;border:1px solid var(--line);border-radius:8px;background:var(--card)}
table{border-collapse:collapse;width:100%;font-size:.9rem}
th,td{text-align:left;padding:6px 10px;border-bottom:1px solid var(--line);vertical-align:top}
th{background:var(--head);cursor:pointer;white-space:nowrap}
td.cyt{min-width:220px}
.brak{color:var(--muted);font-style:italic}
input.filtr{width:100%;max-width:360px;padding:6px 8px;margin:0 0 8px;border:1px solid var(--line);border-radius:6px;background:var(--card);color:var(--fg);font:inherit}
code{font-family:ui-monospace,Consolas,monospace;font-size:.85em}
a{color:var(--accent)}
.ramka{border:2px solid var(--warn);border-radius:8px;padding:10px 12px;margin:0 0 12px;background:var(--card)}
.chip{display:inline-block;border:1px solid var(--line);border-radius:12px;padding:2px 10px;margin:0 6px 6px 0}
select.rodzaj{padding:6px;margin:0 0 8px;border:1px solid var(--line);border-radius:6px;background:var(--card);color:var(--fg);font:inherit}
details{margin:6px 0}
dl{display:grid;grid-template-columns:max-content 1fr;gap:4px 14px;margin:0}dt{color:var(--muted)}dd{margin:0;overflow-wrap:anywhere}
"""

JS = """
document.querySelectorAll('table.sort').forEach(function(t){
 var body=t.tBodies[0];
 t.tHead.querySelectorAll('th').forEach(function(th,i){
  th.addEventListener('click',function(){
   var d=th.dataset.d==='1'?-1:1;th.dataset.d=d===1?'1':'0';
   Array.from(body.rows).sort(function(a,b){
    return d*a.cells[i].textContent.localeCompare(b.cells[i].textContent,'pl',{numeric:true});
   }).forEach(function(r){body.appendChild(r)});
  });
 });
});
document.querySelectorAll('select.rodzaj').forEach(function(sel){
 sel.addEventListener('change',function(){
  var t=document.getElementById(sel.dataset.t);
  Array.from(t.tBodies[0].rows).forEach(function(r){
   var s=r.querySelector('[data-rodzaj]');r.hidden=sel.value&&(!s||s.dataset.rodzaj!==sel.value);
  });
 });
});
document.querySelectorAll('input.filtr').forEach(function(inp){
 inp.addEventListener('input',function(){
  var q=inp.value.toLowerCase(),t=document.getElementById(inp.dataset.t);
  Array.from(t.tBodies[0].rows).forEach(function(r){
   r.hidden=q&&r.textContent.toLowerCase().indexOf(q)<0;
  });
 });
});
"""


def e(x):
    return html.escape("" if x is None else str(x), quote=True)


def wczytaj(katalog, nazwa):
    p = katalog / nazwa
    if not p.is_file():
        return None
    try:
        return json.loads(p.read_text(encoding="utf-8"))
    except (OSError, ValueError):
        return None


def brak(nazwa):
    return '<p class="brak">brak danych (%s)</p>' % e(nazwa)


def karta(wartosc, opis, zle=False):
    return '<div class="card%s"><b>%s</b><span>%s</span></div>' % (
        " bad" if zle else "", e(wartosc), e(opis))


def link_isap(url):
    """Link tylko http(s); inaczej sam tekst (ochrona przed javascript:)."""
    u = str(url or "")
    if u.lower().startswith(("http://", "https://")):
        return '<a href="%s" rel="noopener noreferrer">ISAP</a>' % e(u)
    return e(u)


def tabela(tid, naglowki, wiersze, filtr=True):
    """wiersze: lista list komorek; komorki sa juz bezpiecznym HTML."""
    out = []
    if filtr:
        out.append('<input class="filtr" data-t="%s" placeholder="Filtruj" aria-label="Filtruj">' % tid)
    out.append('<div class="wrap"><table class="sort" id="%s"><thead><tr>' % tid)
    out.extend("<th>%s</th>" % e(h) for h in naglowki)
    out.append("</tr></thead><tbody>")
    for w in wiersze:
        out.append("<tr>%s</tr>" % "".join("<td>%s</td>" % c for c in w))
    out.append("</tbody></table></div>")
    return "".join(out)


def lista_lub(x):
    return x if isinstance(x, list) else []


def sekcja_liczby(faults, ext, graph):
    karty = []
    st = graph.get("stats") if isinstance(graph, dict) and isinstance(graph.get("stats"), dict) else {}
    nazwy = (("ustawy", "ustawy"), ("przepisy", "przepisy"), ("odeslania", "odesłania"))
    for k, opis in nazwy:
        if k in st:
            karty.append(karta(st[k], opis))
    if isinstance(graph, dict):
        n = graph.get("nodes")
        if isinstance(n, (int, float)):
            karty.append(karta(int(n), "węzły grafu"))
        elif isinstance(n, list):
            karty.append(karta(len(n), "węzły grafu"))
        ed = graph.get("edges")
        if isinstance(ed, list):
            karty.append(karta(len(ed), "krawędzie grafu"))
    if faults is not None:
        f = lista_lub(faults)
        prawo = sum(1 for x in f if isinstance(x, dict) and x.get("kategoria") == "prawo")
        karty.append(karta(prawo, "usterki prawa", prawo > 0))
        karty.append(karta(len(f) - prawo, "usterki źródła"))
    if ext is not None:
        karty.append(karta(len(lista_lub(ext)), "usterki odesłań między ustawami", bool(lista_lub(ext))))
    if not karty:
        return brak("żadne wejście")
    return '<div class="cards">%s</div>' % "".join(karty)


def kotwica(tw):
    """Id kotwicy z nazwy twierdzenia; tylko znaki bezpieczne."""
    return "f-" + "".join(c if (c.isalnum() or c in "_-") else "_" for c in str(tw or ""))


def sekcja_usterki(faults, kategoria, tid):
    if faults is None:
        return brak("faults.json")
    f = [x for x in lista_lub(faults) if isinstance(x, dict) and x.get("kategoria") == kategoria]
    if not f:
        return '<p class="brak">Brak usterek tej kategorii.</p>'
    rodzaje = {}
    for x in f:
        rodzaje.setdefault(str(x.get("rodzaj") or "(brak)"), []).append(x)
    out = ['<p class="rodzaje">']
    out.append(" ".join('<span class="chip">%s: <b>%d</b></span>' % (e(r), len(v))
                        for r, v in sorted(rodzaje.items())))
    out.append("</p>")
    out.append('<select class="rodzaj" data-t="%s" aria-label="Filtr rodzaju"><option value="">Wszystkie rodzaje</option>%s</select>'
               % (tid, "".join('<option value="%s">%s</option>' % (e(r), e(r)) for r in sorted(rodzaje))))
    wiersze = []
    for r, v in sorted(rodzaje.items()):
        for x in v:
            cyt = '<span class="cyt">%s</span>' % e(x.get("cytat"))
            if x.get("cel_cytat"):
                cyt += '<br><span class="cyt brak">cel: %s</span>' % e(x.get("cel_cytat"))
            k = e(kotwica(x.get("twierdzenie")))
            wiersze.append([e(x.get("eli")), e(x.get("przepis")),
                            '<span data-rodzaj="%s">%s</span>' % (e(r), e(r)), cyt,
                            link_isap(x.get("link")),
                            '<a id="%s" href="#%s"><code>%s</code></a>' % (k, k, e(x.get("twierdzenie")))])
    out.append(tabela(tid, ["Ustawa", "Przepis", "Rodzaj", "Cytat", "Link", "Twierdzenie"], wiersze))
    return "".join(out)


OPIS_KLAS = {
    "sprzecznosc": "Sprzeczność: model Z3 znalazł stan faktyczny, w którym obie normy nakazują sprzeczne rzeczy.",
    "pozorna_lex_specialis": "Pozorna: jedna norma jest szczególna wobec drugiej, więc kolizja znika (lex specialis).",
    "pozorna_wyjatek": "Pozorna: jedna norma jest wyjątkiem od drugiej, więc kolizja znika.",
}


def _cytaty(c):
    if isinstance(c, dict):
        c = [c.get("a"), c.get("b")]
    return lista_lub(c)


def _norma(x):
    mod = x.get("model")
    m = ""
    if isinstance(mod, dict) and mod:
        m = "<br><code>%s</code>" % e(", ".join("%s=%s" % kv for kv in mod.items()))
    cyt = "".join('<br><span class="cyt">%s</span>' % e(c) for c in _cytaty(x.get("cytaty")))
    return "<li><b>%s</b> / <b>%s</b>%s%s</li>" % (e(x.get("a")), e(x.get("b")), cyt, m)


def sekcja_normy(nc):
    if not isinstance(nc, list):
        return brak("norm_candidates.json")
    n = [x for x in nc if isinstance(x, dict)]
    if not n:
        return '<p class="brak">Brak kandydatów.</p>'
    out = []
    spr = [x for x in n if x.get("klasa") == "sprzecznosc"]
    out.append("<h3>Sprzeczności (%d)</h3>" % len(spr))
    out.append("<ul>%s</ul>" % "".join(_norma(x) for x in spr) if spr
               else '<p class="brak">Brak sprzeczności.</p>')
    for kl in sorted({str(x.get("klasa")) for x in n if x.get("klasa") != "sprzecznosc"}):
        g = [x for x in n if str(x.get("klasa")) == kl]
        out.append("<details><summary>%s (%d)</summary><p>%s</p><ul>%s</ul></details>" % (
            e(kl), len(g), e(OPIS_KLAS.get(kl, "Klasa pozorna.")), "".join(_norma(x) for x in g)))
    return "".join(out)


def wilson(k, n, z=1.96):
    """Przedzial ufnosci Wilsona dla odsetka k/n (dla n=0: None)."""
    if not n:
        return None
    p = k / n
    d = 1 + z * z / n
    c = (p + z * z / (2 * n)) / d
    r = z * ((p * (1 - p) / n + z * z / (4 * n * n)) ** 0.5) / d
    return max(0.0, c - r), min(1.0, c + r)


def precyzja_per_rodzaj(werdykty, faults):
    """Per rodzaj usterki: populacja, proba, liczby werdyktow i precyzja.

    Liczymy tylko werdykty biezace (pole `rodzaj`, stan != historyczny; historyczne dotycza usterek, ktore znikly
    z faults.json po poprawkach parsera). `usterka` = potwierdzona w tekscie zrodlowym; `usterka pozorna` = odesłanie
    poprawne w prawie, ale nie wobec analizowanego tekstu (przepis przejsciowy/historyczny, art. zmieniajacy
    pominiety w TJ); `blad parsera` = fałszywy alarm. precyzja = usterka / proba (scisla),
    precyzja_luzna = (usterka + pozorna) / proba."""
    pop = {}
    for x in lista_lub(faults):
        if isinstance(x, dict):
            pop[x.get("rodzaj")] = pop.get(x.get("rodzaj"), 0) + 1
    wiersze = {}
    for w in lista_lub(werdykty):
        if not isinstance(w, dict) or not w.get("rodzaj") or w.get("stan") == "historyczny":
            continue
        r = wiersze.setdefault(w["rodzaj"], {"proba": 0, "usterka": 0, "pozorna": 0, "blad_parsera": 0})
        r["proba"] += 1
        wd = str(w.get("werdykt") or "")
        r["usterka" if wd == "usterka" else "pozorna" if wd == "usterka pozorna" else "blad_parsera"] += 1
    wynik = []
    for rodzaj, r in sorted(wiersze.items()):
        n = r["proba"]
        wynik.append({"rodzaj": rodzaj, "populacja": pop.get(rodzaj), **r,
                      "precyzja": r["usterka"] / n, "precyzja_luzna": (r["usterka"] + r["pozorna"]) / n,
                      "przedzial": wilson(r["usterka"], n), "przedzial_luzny": wilson(r["usterka"] + r["pozorna"], n)})
    return wynik


def sekcja_precyzja(werdykty, faults):
    if werdykty is None:
        return brak("werdykty_usterek.json")
    wiersze = precyzja_per_rodzaj(werdykty, faults)
    if not wiersze:
        return '<p class="brak">Brak werdyktów z odczytu.</p>'

    def proc(x, p):
        a, b = p if p else (0, 0)
        return "%.0f%% (%.0f-%.0f%%)" % (100 * x, 100 * a, 100 * b)

    tab = [[e(r["rodzaj"]), e(r["populacja"]), e(r["proba"]), e(r["usterka"]), e(r["pozorna"]), e(r["blad_parsera"]),
            e(proc(r["precyzja"], r["przedzial"])), e(proc(r["precyzja_luzna"], r["przedzial_luzny"]))] for r in wiersze]
    opis = ('<p>Losowanie warstwowe po rodzaju, werdykt z odczytu tekstu źródłowego przepisu. Precyzja ścisła = '
            'usterka potwierdzona / próba; luźna dolicza usterki pozorne (odesłanie poprawne w prawie, ale nie wobec '
            'analizowanego tekstu). W nawiasie przedział ufności Wilsona 95%.</p>')
    return opis + tabela("t-precyzja", ["Rodzaj", "Populacja", "Próba", "Usterka", "Pozorna", "Błąd parsera",
                                        "Precyzja ścisła", "Precyzja luźna"], tab, filtr=False)


def sekcja_jakosc(d):
    if not isinstance(d, dict):
        return brak("diagnostics.json")
    pola = (("akty", "Liczba aktów"), ("wywrotki_parsera", "Wywrotki parsera"),
            ("akty_bez_tekstu", "Akty bez tekstu"))
    karty = []
    for k, n in pola:
        v = d.get(k)
        if isinstance(v, list):
            v = len(v)
        if v is not None:
            karty.append(karta(v, n, k != "akty" and bool(v)))
    return '<div class="cards">%s</div>' % "".join(karty) if karty else brak("diagnostics.json")


def ramka_uczciwosci(faults):
    if faults is None:
        return ""
    f = [x for x in lista_lub(faults) if isinstance(x, dict)]
    prawo = sum(1 for x in f if x.get("kategoria") == "prawo")
    return ('<aside class="ramka"><b>Uczciwość raportu:</b> usterek prawa: %d, usterek źródła: %d. '
            'Usterki źródła to błędy HTML w ISAP, nie błędy prawa.</aside>' % (prawo, len(f) - prawo))


def sekcja_ext(ext):
    if ext is None:
        return brak("ext_faults.json")
    f = [x for x in lista_lub(ext) if isinstance(x, dict)]
    if not f:
        return '<p class="brak">Brak usterek odesłań.</p>'
    wiersze = [[e(x.get("eli")), e(x.get("przepis")), e(x.get("cel")), e(x.get("status")),
                e(x.get("cytat")), "<code>%s</code>" % e(x.get("twierdzenie"))] for x in f]
    return tabela("t-ext", ["Ustawa", "Przepis", "Cel", "Status", "Cytat", "Twierdzenie"], wiersze)


def nazwa_wezla(x):
    if isinstance(x, dict):
        return x.get("art") or x.get("id") or json.dumps(x, ensure_ascii=False)
    return x


def sekcja_graf(g):
    if not isinstance(g, dict):
        return brak("graph.json")
    out = []
    cyk = lista_lub(g.get("cycles"))
    out.append("<h3>Pętle (%d)</h3>" % len(cyk))
    if cyk:
        out.append("<ul>%s</ul>" % "".join(
            "<li><code>%s</code></li>" % e(" → ".join(str(nazwa_wezla(v)) for v in c) if isinstance(c, list) else c)
            for c in cyk))
    else:
        out.append('<p class="brak">Brak pętli.</p>')
    huby = lista_lub(g.get("hubs"))
    out.append("<h3>Najczęściej cytowane (huby)</h3>")
    if huby:
        wiersze = []
        for h in huby[:20]:
            if isinstance(h, dict):
                licz = h.get("odeslan_do", h.get("in_degree", h.get("count", "")))
                wiersze.append(["<code>%s</code>" % e(nazwa_wezla(h)), e(licz)])
            else:
                wiersze.append(["<code>%s</code>" % e(h), ""])
        out.append(tabela("t-huby", ["Przepis", "Odesłań do"], wiersze, filtr=False))
    else:
        out.append('<p class="brak">Brak hubów.</p>')
    lan = lista_lub(g.get("longest_chain"))
    out.append("<h3>Najdłuższy łańcuch odesłań (%d)</h3>" % len(lan))
    out.append("<p><code>%s</code></p>" % e(" → ".join(str(nazwa_wezla(v)) for v in lan)) if lan
               else '<p class="brak">Brak łańcucha.</p>')
    sir = g.get("orphans")
    if isinstance(sir, list):
        out.append("<h3>Bez odesłań (%d)</h3>" % len(sir))
        out.append("<p><code>%s</code></p>" % e(", ".join(str(nazwa_wezla(v)) for v in sir[:50]) +
                                                (" …" if len(sir) > 50 else "")))
    elif isinstance(sir, (int, float)):
        out.append("<h3>Bez odesłań (%d)</h3>" % sir)
    return "".join(out)


def sekcja_nowele(n):
    """Ile aktow z t.j. ma nowele ogloszone po najnowszym t.j. (tools/nowele_po_tj.py)."""
    if not n:
        return brak("nowele_po_tj.json")
    p = n.get("podsumowanie", {})
    zl = [a for a in n.get("akty", []) if a.get("nowele_po")]
    zl.sort(key=lambda a: -len(a["nowele_po"]))
    wiersze = [[e(a["akt"]), e(a.get("tj")), e(a.get("data_tj") or ""), str(len(a["nowele_po"]))] for a in zl[:50]]
    return (karta(f'{p.get("z_nowela_po_tj")} z {p.get("akty_z_tj")}', "aktow z t.j. ma nowele po najnowszym t.j. (tryb: %s)" % p.get("tryb"))
            + tabela("t-nowele", ["Akt", "Najnowszy t.j.", "Data t.j.", "Nowel po t.j."], wiersze))


def sekcja_meta(m):
    if not isinstance(m, dict):
        return brak("meta.json")
    pola = (("data", "Data tekstu"), ("lean", "Wersja Lean"), ("git_commit", "Commit"), ("tryb", "Tryb"))
    rows = ["<dt>%s</dt><dd>%s</dd>" % (e(n), e(m.get(k))) for k, n in pola if k in m]
    cz = m.get("czasy_s")
    if isinstance(cz, dict):
        rows.append("<dt>Czasy (s)</dt><dd>%s</dd>" % e(", ".join("%s: %s" % kv for kv in cz.items())))
    return "<dl>%s</dl>" % "".join(rows) if rows else brak("meta.json")


def zbuduj(katalog):
    faults = wczytaj(katalog, "faults.json")
    if isinstance(faults, list):  # zdjete regula (#126) to nie usterki raportu
        faults = [x for x in faults if not (isinstance(x, dict) and x.get("kategoria") == "regula")]
    ext = wczytaj(katalog, "ext_faults.json")
    graph = wczytaj(katalog, "graph.json")
    meta = wczytaj(katalog, "meta.json")
    nc = wczytaj(katalog, "norm_candidates.json")
    diag = wczytaj(katalog, "diagnostics.json")
    nowele = wczytaj(katalog, "nowele_po_tj.json")
    werdykty = wczytaj(katalog, "werdykty_usterek.json")
    sekcje = [
        ("liczby", "Liczby", sekcja_liczby(faults, ext, graph)),
        ("usterki-prawa", "Usterki prawa", sekcja_usterki(faults, "prawo", "t-prawo")),
        ("usterki-zrodla", "Usterki źródła", sekcja_usterki(faults, "zrodlo", "t-zrodlo")),
        ("precyzja", "Precyzja usterek", sekcja_precyzja(werdykty, faults)),
        ("normy", "Normy (pilot Z3)", sekcja_normy(nc)),
        ("odeslania", "Odesłania między ustawami", sekcja_ext(ext)),
        ("graf", "Graf odesłań", sekcja_graf(graph)),
        ("jakosc", "Jakość danych", sekcja_jakosc(diag)),
        ("nowele", "Nowele po tekście jednolitym", sekcja_nowele(nowele)),
        ("meta", "Metadane przebiegu", sekcja_meta(meta)),
    ]
    cialo = "".join('<section id="%s"><h2>%s</h2>%s</section>' % (i, e(t), h) for i, t, h in sekcje)
    return ('<!doctype html><html lang="pl"><head><meta charset="utf-8">'
            '<meta name="viewport" content="width=device-width,initial-scale=1">'
            '<title>Raport pl-law-verify</title><style>%s</style></head><body><main>'
            '<h1>Raport pl-law-verify</h1>%s%s</main><script>%s</script></body></html>' % (CSS, ramka_uczciwosci(faults), cialo, JS))


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--results", default=str(ROOT / "results"))
    ap.add_argument("--out", default=None)
    a = ap.parse_args()
    kat = pathlib.Path(a.results)
    out = pathlib.Path(a.out) if a.out else kat / "report.html"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(zbuduj(kat), encoding="utf-8")
    print(out)


if __name__ == "__main__":
    main()
