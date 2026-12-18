"""Strony HTML z wynikow prawa: <results>/prawo/graf.html i <results>/prawo/licznik.html.

Uzycie: python tools/prawo_html.py [--results results]
Wejscia (kazde opcjonalne): <results>/prawo/graf.json, <results>/prawo/licznik.json.
"""
import argparse
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from report import CSS, brak, e, karta, lista_lub, tabela, wczytaj  # noqa: E402

CYTO_URL = "https://cdnjs.cloudflare.com/ajax/libs/cytoscape/3.30.2/cytoscape.min.js"

CSS_EXTRA = """
:root{--szary:#8b8b85}
@media (prefers-color-scheme:dark){:root:not([data-theme="light"]){--szary:#7a7a74}}
:root[data-theme="dark"]{--bg:#141413;--fg:#ecece6;--muted:#a0a09a;--card:#1d1d1b;--line:#3a3a36;--accent:#7db0ff;--bad:#ff8a80;--warn:#e3b341;--ok:#56d364;--head:#262624;--szary:#7a7a74}
#graf{height:68vh;min-height:360px;border:1px solid var(--line);border-radius:8px;background:var(--card)}
.uklad{display:grid;grid-template-columns:1fr;gap:12px}
@media (min-width:800px){.uklad{grid-template-columns:minmax(0,2fr) minmax(0,1fr)}}
.panel{border:1px solid var(--line);border-radius:8px;background:var(--card);padding:10px 12px;min-height:200px}
.panel h2{border:0;margin:.2em 0 .4em;font-size:1.05rem}
.legenda .chip{display:inline-flex;align-items:center;gap:6px}
.kropka{display:inline-block;width:10px;height:10px;border-radius:50%}
.st-czysty{background:var(--ok)}.st-usterki{background:var(--bad)}.st-martwe{background:var(--szary)}
fieldset.filtry{border:1px solid var(--line);border-radius:8px;margin:8px 0;padding:6px 12px}
fieldset.filtry label{margin-right:14px}
"""

STANY = (("czysty", "czysty"), ("usterki", "usterki"), ("martwe", "martwe"))
POLA = (
    ("faults", "usterki (faults)"),
    ("deadFaults", "martwe usterki"),
    ("jednostki", "jednostki"),
    ("odeslania", "odesłania"),
    ("twierdzenia", "twierdzenia"),
)

GRAF_JS = """
(function(){
 var css = getComputedStyle(document.documentElement);
 function kol(n){ return css.getPropertyValue(n).trim(); }
 var kontener = document.getElementById('graf');
 if (typeof cytoscape !== 'function') {
  kontener.textContent = 'Nie udało się wczytać biblioteki cytoscape z cdnjs.';
  return;
 }
 var cy = cytoscape({
  container: kontener,
  elements: {nodes: DANE.wezly, edges: DANE.krawedzie},
  style: [
   {selector: 'node', style: {'background-color': kol('--szary'), 'label': 'data(label)',
     'font-size': 10, 'color': kol('--fg'), 'text-valign': 'bottom', 'text-margin-y': 4,
     'text-wrap': 'ellipsis', 'text-max-width': 90, 'width': 18, 'height': 18,
     'border-width': 1, 'border-color': kol('--line')}},
   {selector: 'node[stan = "czysty"]', style: {'background-color': kol('--ok')}},
   {selector: 'node[stan = "usterki"]', style: {'background-color': kol('--bad')}},
   {selector: 'node[stan = "martwe"]', style: {'background-color': kol('--szary')}},
   {selector: 'edge', style: {'width': 1.2, 'line-color': kol('--line'),
     'target-arrow-color': kol('--muted'), 'target-arrow-shape': 'triangle',
     'arrow-scale': 0.8, 'curve-style': 'bezier', 'opacity': 0.8}},
   {selector: 'node:selected', style: {'border-width': 3, 'border-color': kol('--accent')}}
  ],
  layout: {name: 'cose', animate: false, padding: 20}
 });

 function odswiez(){
  var pokaz = {};
  document.querySelectorAll('input[data-stan]').forEach(function(cb){
   pokaz[cb.dataset.stan] = cb.checked;
  });
  cy.batch(function(){
   cy.nodes().forEach(function(n){
    var ok = pokaz[n.data('stan')] !== false;
    n.style('display', ok ? 'element' : 'none');
   });
   cy.edges().forEach(function(k){
    var ok = k.source().style('display') === 'element' && k.target().style('display') === 'element';
    k.style('display', ok ? 'element' : 'none');
   });
  });
 }
 document.querySelectorAll('input[data-stan]').forEach(function(cb){
  cb.addEventListener('change', odswiez);
 });

 var panel = document.getElementById('panel');
 function wyczysc(){
  panel.textContent = '';
  var p = document.createElement('p');
  p.className = 'brak';
  p.textContent = 'Kliknij węzeł, żeby zobaczyć jego dane.';
  panel.appendChild(p);
 }
 function dodaj(dl, nazwa, wartosc){
  var dt = document.createElement('dt'); dt.textContent = nazwa;
  var dd = document.createElement('dd');
  dd.textContent = (wartosc === null || wartosc === undefined || wartosc === '') ? 'brak' : String(wartosc);
  dl.appendChild(dt); dl.appendChild(dd);
 }
 cy.on('tap', 'node', function(ev){
  var n = ev.target, d = n.data('dane') || {};
  panel.textContent = '';
  var h = document.createElement('h2'); h.textContent = n.data('label'); panel.appendChild(h);
  var dl = document.createElement('dl');
  dodaj(dl, 'id', n.data('id'));
  dodaj(dl, 'stan', n.data('stan'));
  DANE.pola.forEach(function(p){ dodaj(dl, p[1], d[p[0]]); });
  panel.appendChild(dl);
 });
 cy.on('tap', function(ev){ if (ev.target === cy) { wyczysc(); } });
 wyczysc();
})();
"""


def _strona(tytul, cialo, skrypt=""):
    return ('<!doctype html><html lang="pl"><head><meta charset="utf-8">'
            '<meta name="viewport" content="width=device-width,initial-scale=1">'
            '<title>%s</title><style>%s%s</style></head><body><main>'
            '<h1>%s</h1>%s</main>%s</body></html>') % (e(tytul), CSS, CSS_EXTRA, e(tytul), cialo, skrypt)


def _json_w_skrypcie(obj):
    """JSON bezpieczny do wstawienia w <script>: bez < > & (brak zamkniecia tagu)."""
    s = json.dumps(obj, ensure_ascii=False)
    return s.replace("<", "\\u003c").replace(">", "\\u003e").replace("&", "\\u0026")


def _id(x):
    return None if x is None else str(x)


def graf_html(graf):
    if not isinstance(graf, dict):
        return _strona("Graf prawa", brak("graf.json"))
    ids = set()
    wezly = []
    for w in lista_lub(graf.get("wezly")):
        if not isinstance(w, dict) or _id(w.get("id")) is None:
            continue
        wid = _id(w.get("id"))
        if wid in ids:
            continue
        ids.add(wid)
        stan = str(w.get("stan") or "")
        wezly.append({"data": {"id": wid, "label": str(w.get("tytul") or wid), "stan": stan,
                               "dane": {k: w.get(k) for k, _ in POLA}}})
    krawedzie = []
    pominiete = 0
    for i, k in enumerate(lista_lub(graf.get("krawedzie"))):
        if not isinstance(k, dict):
            continue
        z, do = _id(k.get("z")), _id(k.get("do"))
        if z in ids and do in ids:
            krawedzie.append({"data": {"id": "k%d" % i, "source": z, "target": do, "waga": k.get("waga")}})
        else:
            pominiete += 1
    if not wezly:
        return _strona("Graf prawa", brak("graf.json: brak węzłów"))
    dane = {"wezly": wezly, "krawedzie": krawedzie, "pola": [list(p) for p in POLA]}
    legenda = "".join('<span class="chip"><i class="kropka st-%s"></i>%s</span>' % (k, e(o))
                      for k, o in STANY)
    filtry = "".join('<label><input type="checkbox" data-stan="%s" checked> %s</label>' % (k, e(o))
                     for k, o in STANY)
    uwagi = ""
    if pominiete:
        uwagi = '<p class="brak">Pominięto krawędzi z nieznanym węzłem: %d.</p>' % pominiete
    cialo = (
        '<p>Węzłów: %d, krawędzi: %d. Kolor węzła oznacza stan.</p>'
        '<div class="legenda">%s</div>'
        '<fieldset class="filtry"><legend>Pokaż stan</legend>%s</fieldset>%s'
        '<div class="uklad"><div id="graf" role="img" aria-label="Graf odesłań między twierdzeniami"></div>'
        '<aside id="panel" class="panel" aria-live="polite"></aside></div>'
    ) % (len(wezly), len(krawedzie), legenda, filtry, uwagi)
    skrypt = ('<script src="%s"></script><script>var DANE=%s;</script><script>%s</script>'
              % (CYTO_URL, _json_w_skrypcie(dane), GRAF_JS))
    return _strona("Graf prawa", cialo, skrypt)


def _wart(v):
    return "brak" if v is None else v


def licznik_html(lic):
    if not isinstance(lic, dict):
        return _strona("Liczniki prawa", brak("licznik.json"))
    pl = lic.get("pl") if isinstance(lic.get("pl"), dict) else {}
    lean = lic.get("lean_us_law") if isinstance(lic.get("lean_us_law"), dict) else None

    proc = pl.get("proc_czystych")
    kafle = [
        karta(_wart(pl.get("akty")), "akty"),
        karta(_wart(pl.get("jednostki")), "jednostki"),
        karta(_wart(pl.get("odeslania")), "odesłania"),
        karta(_wart(pl.get("twierdzenia")), "twierdzenia"),
        karta(_wart(pl.get("akty_czyste")), "akty czyste"),
        karta("brak" if proc is None else "%s%%" % proc, "procent czystych"),
        karta(_wart(pl.get("czas_buildu_s")), "czas buildu (s)"),
    ]

    def lean_cell(v):
        if lean is None:
            return '<span class="brak">brak danych</span>'
        return e(_wart(v))

    pary = lic.get("porownanie") if isinstance(lic.get("porownanie"), list) else None
    if pary is None:  # starszy licznik.json bez pol 4 par: tylko to, co jest
        pary = [{"opis": "jednostki (stary format)", "pl": pl.get("jednostki"),
                 "lean_us_law": lean.get("jednostki") if lean else None},
                {"opis": "twierdzenia", "pl": pl.get("twierdzenia"),
                 "lean_us_law": lean.get("twierdzenia") if lean else None},
                {"opis": "sorry", "pl": pl.get("sorry"), "lean_us_law": lean.get("sorry") if lean else None}]
    wiersze = [[e(str(p.get("opis", p.get("miara", "")))), e(_wart(p.get("pl"))), lean_cell(p.get("lean_us_law"))]
               for p in pary if isinstance(p, dict)]
    tab = tabela("t-licznik", ["Miara (osobna para, bez sumy)", "PL", "lean-us-law"], wiersze, filtr=False)

    if lean is None:
        opis = brak("lean_us_law")
    else:
        pola = (("zrodlo", "źródło"), ("commit", "commit"), ("data_pobrania", "data pobrania"),
                ("pliki_lean", "pliki Lean"), ("jednostki_opis", "jednostki"), ("uwagi", "uwagi"))
        opis = "<dl>%s</dl>" % "".join("<dt>%s</dt><dd>%s</dd>" % (e(n), e(_wart(lean.get(k))))
                                       for k, n in pola if k in lean)

    cialo = (
        '<section><h2>Liczby</h2><div class="cards">%s</div>'
        '<p class="brak">Dane PL z: %s</p></section>'
        '<section><h2>PL vs lean-us-law</h2>%s</section>'
        '<section><h2>Źródło lean-us-law</h2>%s</section>'
    ) % ("".join(kafle), e(_wart(pl.get("data"))), tab, opis)
    return _strona("Liczniki prawa", cialo)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--results", default="results")
    a = ap.parse_args()
    kat = pathlib.Path(a.results) / "prawo"
    kat.mkdir(parents=True, exist_ok=True)
    graf = wczytaj(kat, "graf.json")
    lic = wczytaj(kat, "licznik.json")
    for nazwa, tresc in (("graf.html", graf_html(graf)), ("licznik.html", licznik_html(lic))):
        out = kat / nazwa
        out.write_text(tresc, encoding="utf-8")
        print(out)


if __name__ == "__main__":
    main()
