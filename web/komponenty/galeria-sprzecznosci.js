// <galeria-sprzecznosci> – pary norm wskazane przez Z3 (Refs #29).
// API: el.dane = dowody.json. Zdarzenie 'wybierz-norme' {detail:{id}}.
// Wszystkie dane z JSON trafiają do DOM przez textContent.
import { TOKENY, WSPOLNE, ikona, ladnie, MODALNOSC, KLASY } from "./tokeny.js";

const STYL = `${TOKENY}${WSPOLNE}
:host{position:relative}
.pasek{display:flex;flex-wrap:wrap;gap:var(--sp-24) var(--sp-40);align-items:flex-end;justify-content:space-between;margin-bottom:var(--sp-24)}
.liczniki{display:flex;gap:var(--sp-40);flex-wrap:wrap}
.licznik{display:grid;gap:var(--sp-2)}
.licznik b{font:600 var(--t-3xl)/1 var(--font-ui);letter-spacing:-.02em;font-variant-numeric:tabular-nums}
.licznik span{display:inline-flex;align-items:center;gap:var(--sp-8);color:var(--tekst-2);font-size:var(--t-sm)}
.licznik.sprz span .ik{color:var(--sprz)}.licznik.poz span .ik{color:var(--poz)}

.siatka{display:grid;grid-template-columns:repeat(auto-fill,minmax(min(440px,100%),1fr));gap:var(--sp-24)}
.karta{position:relative;min-width:0;display:flex;flex-direction:column;gap:var(--sp-16);padding:var(--sp-24);
  background:var(--pow);border-radius:var(--r-duzy);box-shadow:var(--cien-1);
  transition:transform var(--dur-krotki) var(--ease-wejscie)}
.karta::after{content:"";position:absolute;inset:0;border-radius:inherit;box-shadow:var(--cien-2);opacity:0;pointer-events:none;
  transition:opacity var(--dur-krotki) var(--ease-wejscie)}
.karta[aria-current="true"]{background:var(--akcent-tlo);box-shadow:0 0 0 2px var(--akcent)}
.karta:hover,.karta:focus-within{transform:translateY(-2px)}
.karta:hover::after,.karta:focus-within::after{opacity:1}
.karta>*{position:relative;z-index:1}
.karta>.plak{align-self:flex-start}
.kontekst{color:var(--tekst-2);font-size:var(--t-base);overflow-wrap:anywhere}

.para{display:grid;grid-template-columns:minmax(0,1fr);gap:var(--sp-4);align-items:start}
.sprzez{display:flex;align-items:center;gap:var(--sp-12);color:var(--tekst-2);margin:var(--sp-4) 0}
.sprzez::before,.sprzez::after{content:"";flex:1;height:1px;background:var(--linia)}
.norma{min-width:0;display:flex;flex-direction:column;gap:var(--sp-8);padding:var(--sp-4) 0 var(--sp-4) var(--sp-12);box-shadow:inset 3px 0 0 transparent}
.norma.wybrana{box-shadow:inset 3px 0 0 var(--akcent)}
.licznik.zero b,.licznik.zero span,.licznik.zero span .ik{color:var(--tekst-2);opacity:.8}
.segment button[aria-disabled="true"]{opacity:.55;cursor:not-allowed}
.segment button[aria-disabled="true"]:hover{color:var(--tekst-2)}
.przepis{font:600 var(--t-base)/1.3 var(--font-ui);overflow-wrap:anywhere}
.modal{display:inline-flex;align-items:center;gap:var(--sp-4);align-self:flex-start;font-size:var(--t-sm);font-weight:600;color:var(--tekst)}
.modal.zakaz{text-decoration:underline;text-decoration-thickness:2px;text-underline-offset:3px}
.cytat{font:400 var(--t-base)/1.55 var(--font-szeryf);color:var(--tekst);overflow-wrap:anywhere;
  display:-webkit-box;-webkit-box-orient:vertical;-webkit-line-clamp:3;line-clamp:3;overflow:hidden}
.cytat.rozw{display:block;-webkit-line-clamp:unset;line-clamp:unset;overflow:visible}
.akcje{display:flex;flex-wrap:wrap;gap:var(--sp-4) var(--sp-8);margin-top:auto}
.link{display:inline-flex;align-items:center;gap:var(--sp-4);min-height:44px;padding:0 var(--sp-8);margin-left:calc(var(--sp-8) * -1);
  border:0;border-radius:var(--r-maly);background:transparent;color:var(--akcent);font-size:var(--t-sm);font-weight:600;
  transition:background-color var(--dur-mikro) var(--ease-wejscie)}
.link:hover{background:var(--akcent-tlo)}
.link.cichy{color:var(--tekst-2);font-weight:500}
.link.cichy:hover{color:var(--tekst);background:transparent}
.link .ik{transition:transform var(--dur-krotki) var(--ease-wejscie)}
.link[aria-expanded="true"] .ik{transform:rotate(180deg)}

.z3{display:grid;gap:var(--sp-8);padding-top:var(--sp-16);border-top:1px solid var(--linia)}
.z3 h3{font:600 var(--t-base)/1.3 var(--font-ui)}
.z3 .podsumowanie{color:var(--tekst-2);font-size:var(--t-base)}
.chipy{display:flex;flex-wrap:wrap;gap:var(--sp-8)}
.chipy .chip{display:inline-flex;align-items:center;gap:var(--sp-4);padding:var(--sp-2) var(--sp-8) var(--sp-2) var(--sp-4);border-radius:var(--r-pig);
  font:400 var(--t-xs)/1.5 var(--font-mono);background:var(--ok-tlo);color:var(--ok);overflow-wrap:anywhere}
.chipy .chip.nie{background:var(--studnia);color:var(--tekst-2)}
.reszta{display:none}.reszta.otwarte{display:flex}
.lean{font:400 var(--t-xs)/1.4 var(--font-mono);color:var(--tekst-2)}

.pusto{display:grid;justify-items:center;gap:var(--sp-12);padding:var(--sp-64) var(--sp-24);text-align:center;color:var(--tekst-2);
  background:var(--pow);border-radius:var(--r-duzy);box-shadow:var(--cien-1)}
.pusto p{max-width:42ch;color:var(--tekst)}

@media (prefers-reduced-motion:no-preference){
  .karta{animation:wejscie var(--dur-dlugi) var(--ease-wejscie) backwards;animation-delay:calc(var(--i,0) * 40ms)}
  @keyframes wejscie{from{opacity:0;transform:translateY(12px)}}
}
@media (max-width:599px){
  .karta{padding:var(--sp-16)}
  .licznik b{font-size:var(--t-2xl)}
  .liczniki{gap:var(--sp-24)}
  .segment{width:100%}.segment button{flex:1;padding:0 var(--sp-8)}
}
`;

const OBIEKT = o => (o && typeof o === "object" ? o : {});

class GaleriaSprzecznosci extends HTMLElement {
  constructor() {
    super();
    this._dane = null;
    this._filtr = "wszystkie";
    this._wybrana = null;
    this._rozw = new Set();
    this._root = this.attachShadow({ mode: "open" });
    this._root.addEventListener("click", e => this._klik(e));
  }
  get dane() { return this._dane; }
  set dane(v) { this._dane = v && typeof v === "object" ? v : null; this._render(); }
  connectedCallback() { this._render(); }
  get wybrana() { return this._wybrana; }
  set wybrana(id) {
    this._wybrana = id;
    this._root.querySelectorAll("[data-norma]").forEach(n => n.classList.toggle("wybrana", n.dataset.norma === id));
    this._root.querySelectorAll(".karta").forEach(c => {
      if (c.dataset.a === id || c.dataset.b === id) c.setAttribute("aria-current", "true"); else c.removeAttribute("aria-current");
    });
  }

  _klik(e) {
    const t = e.target.closest?.("[data-filtr],[data-id],[data-rozwin],[data-model]");
    if (!t) return;
    if (t.getAttribute("aria-disabled") === "true") return;
    if (t.dataset.filtr) { this._filtr = t.dataset.filtr; this._render(); }
    else if (t.dataset.id) {
      this.wybrana = t.dataset.id;
      this.dispatchEvent(new CustomEvent("wybierz-norme", { detail: { id: t.dataset.id }, bubbles: true, composed: true }));
    } else if (t.dataset.rozwin) {
      const k = t.dataset.rozwin, otw = !this._rozw.has(k);
      otw ? this._rozw.add(k) : this._rozw.delete(k);
      t.setAttribute("aria-expanded", String(otw));
      t.querySelector(".lt").textContent = otw ? "Zwiń cytat" : "Rozwiń cytat";
      t.closest(".norma").querySelector(".cytat").classList.toggle("rozw", otw);
    } else if (t.dataset.model) {
      const blok = t.closest(".z3").querySelector(".reszta");
      const otw = !blok.classList.contains("otwarte");
      blok.classList.toggle("otwarte", otw);
      t.setAttribute("aria-expanded", String(otw));
      t.querySelector(".lt").textContent = otw ? "Ukryj fałszywe fakty" : t.dataset.etykieta;
    }
  }

  _widoczne(kand) {
    if (this._filtr === "sprzecznosci") return kand.filter(k => k.klasa === "sprzecznosc");
    if (this._filtr === "pozorne") return kand.filter(k => k.klasa !== "sprzecznosc");
    return kand;
  }

  _render() {
    const r = this._root;
    r.replaceChildren();
    const st = document.createElement("style");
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
    // Ikony to stałe SVG z tokeny.js (nie dane z JSON), więc innerHTML jest tu bezpieczny.
    const ik = (nazwa, rozm) => { const s = el("span"); s.style.display = "contents"; s.innerHTML = ikona(nazwa, rozm); return s.firstChild; };
    this._el = el; this._ik = ik;

    const kand = Array.isArray(OBIEKT(this._dane).kandydaci) ? this._dane.kandydaci : [];
    const normy = OBIEKT(OBIEKT(this._dane).normy);
    const nSprz = kand.filter(k => k.klasa === "sprzecznosc").length;

    const liczniki = el("div", { cls: "liczniki", attrs: { role: "group", "aria-label": "Liczba par" } });
    for (const [cls, ikn, txt, n] of [["", "wszystkie", "Wszystkie pary", kand.length],
      ["sprz", "sprzecznosc", "Sprzeczności", nSprz], ["poz", "pozorna", "Pozorne", kand.length - nSprz]]) {
      const w = el("div", { cls: "licznik " + cls + (n === 0 ? " zero" : "") }, el("b", { text: String(n) }));
      const s = el("span"); s.append(ik(ikn, 16), document.createTextNode(txt));
      w.append(s); liczniki.append(w);
    }
    const filtry = el("div", { cls: "segment", attrs: { role: "group", "aria-label": "Filtr klasy" } });
    for (const [id, txt] of [["wszystkie", "Wszystkie"], ["sprzecznosci", "Sprzeczności"], ["pozorne", "Pozorne"]]) {
      const off = id === "sprzecznosci" && nSprz === 0;
      const attrs = { type: "button", "aria-pressed": String(this._filtr === id) };
      if (off) { attrs["aria-disabled"] = "true"; attrs.title = "Brak w danych"; }
      filtry.append(el("button", { text: txt, data: { filtr: id }, attrs }));
    }
    r.append(el("div", { cls: "pasek" }, liczniki, filtry));

    const lista = this._widoczne(kand);
    if (!lista.length) {
      const p = el("div", { cls: "pusto", attrs: { role: "status" } });
      p.append(ik("szukaj", 32), el("p", { text: this._filtr === "sprzecznosci"
        ? "Z3 nie wskazał żadnej prawdziwej sprzeczności. Przełącz filtr na „Pozorne”, żeby zobaczyć pary, które tylko wyglądają na kolizje."
        : "Brak par do pokazania w tej kategorii." }));
      r.append(p);
      return;
    }
    const siatka = el("div", { cls: "siatka" });
    lista.forEach((k, i) => siatka.append(this._karta(k, normy, i)));
    r.append(siatka);
  }

  _norma(id, normy, klucz) {
    const el = this._el, ik = this._ik;
    const n = OBIEKT(normy[id]);
    const mod = MODALNOSC[n.modalnosc];
    const box = el("div", { cls: "norma" + (this._wybrana === id ? " wybrana" : ""), data: { norma: String(id) } });
    box.append(el("h3", { cls: "przepis", text: n.przepis || id || "?" }));
    const m = el("span", { cls: "modal " + (n.modalnosc || "") });
    if (mod) m.append(ik(mod.ikona, 16));
    m.append(document.createTextNode(mod ? mod.krotko : (n.modalnosc || "")));
    box.append(m);
    const txt = n.cytat || "";
    const otw = this._rozw.has(klucz);
    box.append(el("p", { cls: "cytat" + (otw ? " rozw" : ""), text: txt ? "„" + txt + "”" : "" }));
    const akcje = el("div", { cls: "akcje" });
    if (txt.length > 110) {
      const b = el("button", { cls: "link cichy", attrs: { type: "button", "aria-expanded": String(otw) }, data: { rozwin: klucz } });
      b.append(el("span", { cls: "lt", text: otw ? "Zwiń cytat" : "Rozwiń cytat" }), ik("szewron", 16));
      akcje.append(b);
    }
    const z = el("button", { cls: "link", attrs: { type: "button", "aria-label": "Zobacz dowód: " + (n.przepis || id) }, data: { id: String(id) } });
    z.append(el("span", { text: "Zobacz dowód" }), ik("strzalka", 16));
    akcje.append(z);
    box.append(akcje);
    return box;
  }

  _karta(k, normy, i) {
    const el = this._el, ik = this._ik;
    const kl = KLASY[k.klasa] || { etykieta: ladnie(k.klasa || "?"), css: "", ikona: "pozorna" };
    const karta = el("article", { cls: "karta" });
    karta.style.setProperty("--i", String(i));
    karta.dataset.a = String(k.a); karta.dataset.b = String(k.b);
    if (this._wybrana === k.a || this._wybrana === k.b) karta.setAttribute("aria-current", "true");
    const pl = el("span", { cls: "plak " + kl.css }); pl.append(ik(kl.ikona, 14), document.createTextNode(kl.etykieta));
    karta.append(pl);
    const kont = [k.czynnosc && ladnie(k.czynnosc), k.podmiot && "podmiot: " + ladnie(k.podmiot)].filter(Boolean).join(" · ");
    if (kont) karta.append(el("p", { cls: "kontekst", text: kont }));

    const sprz = el("span", { cls: "sprzez", attrs: { "aria-label": "kontra" } }); sprz.append(ik("wymiana", 24));
    karta.append(el("div", { cls: "para" }, this._norma(k.a, normy, i + ":a"), sprz, this._norma(k.b, normy, i + ":b")));

    const model = OBIEKT(k.model);
    const wpisy = Object.entries(model);
    const prawda = wpisy.filter(([, v]) => v), falsz = wpisy.filter(([, v]) => !v);
    const z3 = el("section", { cls: "z3" });
    z3.append(el("h3", { text: "Kontrprzykład Z3" }));
    z3.append(el("p", { cls: "podsumowanie", text: wpisy.length ? `${wpisy.length} faktów: ${prawda.length} prawda, ${falsz.length} fałsz. Spełnione:` : "Brak modelu." }));
    const chip = (f, v) => { const c = el("span", { cls: "chip" + (v ? "" : " nie") }); c.append(ik(v ? "ok" : "x", 14), document.createTextNode(f)); return c; };
    const cp = el("div", { cls: "chipy" }); prawda.forEach(([f]) => cp.append(chip(f, true)));
    if (prawda.length) z3.append(cp);
    if (falsz.length) {
      const et = `Pokaż fałszywe fakty (${falsz.length})`;
      const b = el("button", { cls: "link cichy", attrs: { type: "button", "aria-expanded": "false" }, data: { model: "1", etykieta: et } });
      b.append(el("span", { cls: "lt", text: et }), ik("szewron", 16));
      const rs = el("div", { cls: "chipy reszta" }); falsz.forEach(([f]) => rs.append(chip(f, false)));
      z3.append(b, rs);
    }
    if (k.lean_konflikt) z3.append(el("p", { cls: "lean", text: "Lean: " + k.lean_konflikt }));
    karta.append(z3);
    return karta;
  }
}

if (!customElements.get("galeria-sprzecznosci")) customElements.define("galeria-sprzecznosci", GaleriaSprzecznosci);
