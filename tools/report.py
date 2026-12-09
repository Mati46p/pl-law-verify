"""Raport HTML z wynikow przebiegu: jeden samodzielny plik results/report.html.

Uzycie: python tools/report.py [--results results] [--out results/report.html]
Wejscia (kazde opcjonalne): faults.json, ext_faults.json, graph.json, meta.json.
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


def sekcja_usterki(faults, kategoria, tid):
    if faults is None:
        return brak("faults.json")
    f = [x for x in lista_lub(faults) if isinstance(x, dict) and x.get("kategoria") == kategoria]
    if not f:
        return '<p class="brak">Brak usterek tej kategorii.</p>'
    wiersze = [[e(x.get("eli")), e(x.get("przepis")), e(x.get("rodzaj")),
                '<span class="cyt">%s</span>' % e(x.get("cytat")),
                link_isap(x.get("link")), "<code>%s</code>" % e(x.get("twierdzenie"))] for x in f]
    return tabela(tid, ["Ustawa", "Przepis", "Rodzaj", "Cytat", "Link", "Twierdzenie"], wiersze)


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
    ext = wczytaj(katalog, "ext_faults.json")
    graph = wczytaj(katalog, "graph.json")
    meta = wczytaj(katalog, "meta.json")
    sekcje = [
        ("liczby", "Liczby", sekcja_liczby(faults, ext, graph)),
        ("usterki-prawa", "Usterki prawa", sekcja_usterki(faults, "prawo", "t-prawo")),
        ("usterki-zrodla", "Usterki źródła", sekcja_usterki(faults, "zrodlo", "t-zrodlo")),
        ("odeslania", "Odesłania między ustawami", sekcja_ext(ext)),
        ("graf", "Graf odesłań", sekcja_graf(graph)),
        ("meta", "Metadane przebiegu", sekcja_meta(meta)),
    ]
    cialo = "".join('<section id="%s"><h2>%s</h2>%s</section>' % (i, e(t), h) for i, t, h in sekcje)
    return ('<!doctype html><html lang="pl"><head><meta charset="utf-8">'
            '<meta name="viewport" content="width=device-width,initial-scale=1">'
            '<title>Raport lean-pl-law</title><style>%s</style></head><body><main>'
            '<h1>Raport lean-pl-law</h1>%s</main><script>%s</script></body></html>' % (CSS, cialo, JS))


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
