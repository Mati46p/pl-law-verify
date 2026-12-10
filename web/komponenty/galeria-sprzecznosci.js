// <galeria-sprzecznosci> – galeria kandydatów na sprzeczności norm (Refs #29).
// Użycie: el.dane = obiekt dowody.json. Zdarzenie: 'wybierz-norme' {detail:{id}}.
const KLASY = {
  sprzecznosc: { etykieta: 'sprzeczność', css: 'k-sprz' },
  pozorna_lex_specialis: { etykieta: 'pozorna – lex specialis', css: 'k-poz' },
  pozorna_wyjatek: { etykieta: 'pozorna – wyjątek', css: 'k-poz' },
};

const STYL = `
:host{
  --gs-tlo:#f6f7f9;--gs-karta:#fff;--gs-tekst:#1c2430;--gs-przyt:#5b6675;
  --gs-linia:#d9dee5;--gs-akcent:#1f5fbf;
  --gs-sprz:#b3261e;--gs-sprz-tlo:#fde8e6;--gs-poz:#4a5361;--gs-poz-tlo:#e6e9ee;
  --gs-tak:#1a7f37;--gs-nie:#b3261e;
  display:block;color:var(--gs-tekst);background:var(--gs-tlo);
  font:14px/1.45 system-ui,-apple-system,"Segoe UI",sans-serif;padding:16px;box-sizing:border-box;
}
@media (prefers-color-scheme:dark){
  :host{
    --gs-tlo:#12161c;--gs-karta:#1b212a;--gs-tekst:#e6e9ee;--gs-przyt:#9aa5b4;
    --gs-linia:#2d3541;--gs-akcent:#7fb0ff;
    --gs-sprz:#ff8a80;--gs-sprz-tlo:#4a1f1c;--gs-poz:#c3cad5;--gs-poz-tlo:#2b323d;
    --gs-tak:#5fd47f;--gs-nie:#ff8a80;
  }
}
*{box-sizing:border-box}
header{display:flex;flex-wrap:wrap;gap:12px 20px;align-items:center;justify-content:space-between;margin-bottom:16px}
.liczniki{display:flex;flex-wrap:wrap;gap:8px}
.licznik{padding:4px 10px;border-radius:999px;background:var(--gs-karta);border:1px solid var(--gs-linia);font-size:13px}
.licznik b{font-variant-numeric:tabular-nums}
.filtry{display:flex;gap:6px;flex-wrap:wrap}
.filtry button{font:inherit;padding:6px 12px;border-radius:8px;border:1px solid var(--gs-linia);
  background:var(--gs-karta);color:var(--gs-tekst);cursor:pointer}
.filtry button[aria-pressed="true"]{background:var(--gs-akcent);border-color:var(--gs-akcent);color:#fff}
.filtry button:focus-visible,.przepis:focus-visible{outline:2px solid var(--gs-akcent);outline-offset:2px}
.siatka{display:grid;grid-template-columns:repeat(auto-fill,minmax(420px,1fr));gap:16px}
.karta{background:var(--gs-karta);border:1px solid var(--gs-linia);border-radius:12px;padding:14px;
  display:flex;flex-direction:column;gap:12px;min-width:0}
.plakietka{align-self:flex-start;padding:3px 10px;border-radius:999px;font-size:12px;font-weight:600}
.k-sprz{background:var(--gs-sprz-tlo);color:var(--gs-sprz)}
.k-poz{background:var(--gs-poz-tlo);color:var(--gs-poz)}
.meta{color:var(--gs-przyt);font-size:12px}
.normy{display:grid;grid-template-columns:1fr 1fr;gap:10px}
.norma{border:1px solid var(--gs-linia);border-radius:8px;padding:10px;min-width:0}
.przepis{all:unset;cursor:pointer;color:var(--gs-akcent);font-weight:600;text-decoration:underline;
  display:inline-block;max-width:100%;overflow-wrap:anywhere}
.modalnosc{display:block;color:var(--gs-przyt);font-size:12px;margin:2px 0 6px}
blockquote{margin:0;padding-left:8px;border-left:3px solid var(--gs-linia);font-size:13px;overflow-wrap:anywhere}
h3{margin:0 0 4px;font-size:13px}
ul{list-style:none;margin:0;padding:0;display:flex;flex-direction:column;gap:2px}
li{font-size:13px;overflow-wrap:anywhere}
.tak{color:var(--gs-tak)}.nie{color:var(--gs-nie)}
.lean{margin-top:6px;font-family:ui-monospace,Consolas,monospace;font-size:12px;color:var(--gs-przyt);overflow-wrap:anywhere}
.pusto{padding:32px;text-align:center;color:var(--gs-przyt);background:var(--gs-karta);
  border:1px dashed var(--gs-linia);border-radius:12px}
@media (max-width:599px){
  :host{padding:12px}
  .siatka{grid-template-columns:1fr}
  .normy{grid-template-columns:1fr}
}
`;

class GaleriaSprzecznosci extends HTMLElement {
  constructor() {
    super();
    this._dane = null;
    this._filtr = 'wszystkie';
    this._root = this.attachShadow({ mode: 'open' });
    this._root.addEventListener('click', (e) => this._klik(e));
  }

  get dane() { return this._dane; }
  set dane(v) { this._dane = v && typeof v === 'object' ? v : null; this._render(); }

  connectedCallback() { this._render(); }

  _klik(e) {
    const t = e.target.closest ? e.target.closest('[data-filtr],[data-id]') : null;
    if (!t) return;
    if (t.dataset.filtr) {
      this._filtr = t.dataset.filtr;
      this._render();
    } else if (t.dataset.id) {
      this.dispatchEvent(new CustomEvent('wybierz-norme', {
        detail: { id: t.dataset.id }, bubbles: true, composed: true,
      }));
    }
  }

  _widoczne(kand) {
    if (this._filtr === 'sprzecznosci') return kand.filter((k) => k.klasa === 'sprzecznosc');
    if (this._filtr === 'pozorne') return kand.filter((k) => k.klasa !== 'sprzecznosc');
    return kand;
  }

  _render() {
    const r = this._root;
    r.replaceChildren();
    const st = document.createElement('style');
    st.textContent = STYL;
    r.append(st);

    const el = (tag, o = {}, ...dzieci) => {
      const n = document.createElement(tag);
      if (o.cls) n.className = o.cls;
      if (o.text != null) n.textContent = o.text;
      if (o.attrs) for (const k in o.attrs) n.setAttribute(k, o.attrs[k]);
      if (o.data) for (const k in o.data) n.dataset[k] = o.data[k];
      for (const d of dzieci) if (d) n.append(d);
      return n;
    };

    const kand = Array.isArray(this._dane && this._dane.kandydaci) ? this._dane.kandydaci : [];
    const normy = (this._dane && this._dane.normy) || {};
    const lic = { sprzecznosc: 0, pozorna_lex_specialis: 0, pozorna_wyjatek: 0 };
    for (const k of kand) if (k.klasa in lic) lic[k.klasa]++;

    const liczniki = el('div', { cls: 'liczniki' });
    const dodajLicznik = (txt, n) => {
      const c = el('span', { cls: 'licznik', text: txt + ': ' });
      c.append(el('b', { text: String(n) }));
      liczniki.append(c);
    };
    dodajLicznik('Sprzeczności', lic.sprzecznosc);
    dodajLicznik('Pozorne – lex specialis', lic.pozorna_lex_specialis);
    dodajLicznik('Pozorne – wyjątek', lic.pozorna_wyjatek);

    const filtry = el('div', { cls: 'filtry', attrs: { role: 'group', 'aria-label': 'Filtr klasy' } });
    for (const [id, txt] of [['wszystkie', 'Wszystkie'], ['sprzecznosci', 'Sprzeczności'], ['pozorne', 'Pozorne']]) {
      filtry.append(el('button', {
        text: txt, data: { filtr: id },
        attrs: { type: 'button', 'aria-pressed': String(this._filtr === id) },
      }));
    }
    r.append(el('header', {}, liczniki, filtry));

    const lista = this._widoczne(kand);
    if (!lista.length) {
      r.append(el('div', { cls: 'pusto', text: 'Brak kandydatów do pokazania' }));
      return;
    }

    const siatka = el('div', { cls: 'siatka' });
    for (const k of lista) siatka.append(this._karta(k, normy, el));
    r.append(siatka);
  }

  _norma(id, normy, el) {
    const n = normy[id] || {};
    const przepis = n.przepis || id || '?';
    const box = el('div', { cls: 'norma' });
    box.append(el('button', {
      cls: 'przepis', text: przepis, data: { id: String(id) }, attrs: { type: 'button' },
    }));
    box.append(el('span', { cls: 'modalnosc', text: n.modalnosc || '' }));
    box.append(el('blockquote', { text: n.cytat || '' }));
    return box;
  }

  _karta(k, normy, el) {
    const kl = KLASY[k.klasa] || { etykieta: String(k.klasa || '?'), css: 'k-poz' };
    const karta = el('article', { cls: 'karta' });
    karta.append(el('span', { cls: 'plakietka ' + kl.css, text: kl.etykieta }));
    const meta = [k.czynnosc, k.podmiot].filter(Boolean).join(' · ');
    if (meta) karta.append(el('div', { cls: 'meta', text: meta }));

    karta.append(el('div', { cls: 'normy' }, this._norma(k.a, normy, el), this._norma(k.b, normy, el)));

    const z3 = el('section');
    z3.append(el('h3', { text: 'Kontrprzykład Z3' }));
    const ul = el('ul');
    const model = k.model && typeof k.model === 'object' ? k.model : {};
    for (const [fakt, w] of Object.entries(model)) {
      ul.append(el('li', {
        cls: w ? 'tak' : 'nie',
        text: (w ? '✓ ' : '✗ ') + fakt + ': ' + (w ? 'prawda' : 'fałsz'),
      }));
    }
    z3.append(ul);
    if (k.lean_konflikt) z3.append(el('div', { cls: 'lean', text: 'Lean: ' + k.lean_konflikt }));
    karta.append(z3);
    return karta;
  }
}

if (!customElements.get('galeria-sprzecznosci')) {
  customElements.define('galeria-sprzecznosci', GaleriaSprzecznosci);
}
