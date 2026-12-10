// <dowod-trojka> – widok dowodu normy: przepis | Lean | Z3. Refs #29
// Użycie: el.dane = dowody.json; <dowod-trojka norma="kc-535-1">
const STYL = `
:host{
  --tlo:#ffffff;--panel:#f7f7f9;--tekst:#1c1d21;--tekst-2:#5b5f6a;--ramka:#d9dbe1;
  --akcent:#2457c5;--kod-tlo:#f1f2f6;--kw:#8a2be2;--liczba:#8a8f9c;
  --czerw-tlo:#fde8e8;--czerw:#a11d1d;--szary-tlo:#ececf0;--szary:#555a66;
  --zielony:#1c7a3d;--ostrz:#8a5a00;
  display:block;color:var(--tekst);background:var(--tlo);
  font:14px/1.5 system-ui,-apple-system,"Segoe UI",sans-serif;max-width:100%;box-sizing:border-box}
@media (prefers-color-scheme:dark){:host{
  --tlo:#14161a;--panel:#1c1f26;--tekst:#e8e9ed;--tekst-2:#a3a8b5;--ramka:#343947;
  --akcent:#7ea6ff;--kod-tlo:#0f1115;--kw:#c69bff;--liczba:#6c7283;
  --czerw-tlo:#4a1c1c;--czerw:#ffb3b3;--szary-tlo:#2a2e38;--szary:#b4b9c6;
  --zielony:#6fd694;--ostrz:#f0c36a}}
*{box-sizing:border-box}
.siatka{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:12px}
.kol{background:var(--panel);border:1px solid var(--ramka);border-radius:8px;padding:12px;min-width:0}
h3{margin:0 0 8px;font-size:12px;letter-spacing:.06em;text-transform:uppercase;color:var(--tekst-2)}
.przepis{font-weight:600;margin:0 0 6px}
blockquote{margin:0;padding:0 0 0 10px;border-left:3px solid var(--akcent);color:var(--tekst)}
.meta{margin:8px 0 0;padding:0;list-style:none;color:var(--tekst-2);font-size:13px}
.meta b{color:var(--tekst);font-weight:600}
.plik{font:12px ui-monospace,Consolas,monospace;color:var(--tekst-2);margin:0 0 6px;overflow-wrap:anywhere}
pre{margin:0;background:var(--kod-tlo);border:1px solid var(--ramka);border-radius:6px;padding:8px;
  overflow-x:auto;font:12px/1.5 ui-monospace,Consolas,monospace;tab-size:2}
.w{display:block;white-space:pre}
.n{display:inline-block;min-width:3ch;margin-right:1ch;text-align:right;color:var(--liczba);user-select:none}
.k{color:var(--kw);font-weight:600}
.kand{border:1px solid var(--ramka);border-radius:6px;padding:8px;margin:0 0 8px;background:var(--tlo)}
.plak{display:inline-block;padding:1px 8px;border-radius:999px;font-size:12px;font-weight:600;
  background:var(--szary-tlo);color:var(--szary)}
.plak.sprz{background:var(--czerw-tlo);color:var(--czerw)}
.druga{margin:6px 0 4px;overflow-wrap:anywhere}
.model{margin:4px 0 0;padding:0;list-style:none;font:12px ui-monospace,Consolas,monospace}
.model li{display:flex;justify-content:space-between;gap:8px;border-top:1px solid var(--ramka);padding:2px 0}
.tak{color:var(--zielony)}.nie{color:var(--czerw)}
.pusto,.brak{color:var(--tekst-2)}
.brak{padding:12px;border:1px dashed var(--ramka);border-radius:8px}
.zakladki{display:none}
@media (max-width:719px){
  .zakladki{display:flex;gap:4px;margin:0 0 8px}
  .zakladki button{flex:1;padding:8px 4px;border:1px solid var(--ramka);background:var(--panel);
    color:var(--tekst);border-radius:6px;font:inherit;cursor:pointer}
  .zakladki button[aria-selected="true"]{background:var(--akcent);color:var(--tlo);border-color:var(--akcent)}
  .siatka{display:block}
  .kol{display:none}
  .kol.aktywna{display:block}
}`;

const SLOWA = /(:=|\b(?:def|theorem|example|structure|by)\b)/g;
const esc = s => String(s ?? "").replace(/[&<>"]/g, c => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" }[c]));

function kodHtml(kod, start) {
  const od = Number.isFinite(+start) ? +start : 1;
  return String(kod ?? "").split("\n").map((w, i) =>
    `<span class="w"><span class="n">${od + i}</span>${esc(w).replace(SLOWA, '<span class="k">$1</span>')}</span>`
  ).join("");
}

class DowodTrojka extends HTMLElement {
  static get observedAttributes() { return ["norma"]; }
  constructor() {
    super();
    this._dane = null;
    this._tab = 0;
    this.attachShadow({ mode: "open" });
  }
  get dane() { return this._dane; }
  set dane(v) { this._dane = v; this._rysuj(); }
  connectedCallback() { this._rysuj(); }
  attributeChangedCallback() { this._rysuj(); }

  _rysuj() {
    const root = this.shadowRoot;
    const id = this.getAttribute("norma");
    let tresc;
    if (!this._dane) tresc = `<div class="brak">Brak danych dowodów (ustaw właściwość .dane).</div>`;
    else if (!id) tresc = `<div class="brak">Nie wskazano normy (atrybut norma).</div>`;
    else {
      const n = (this._dane.normy || {})[id];
      tresc = n ? this._widok(id, n) : `<div class="brak">Nie znaleziono normy „${esc(id)}” w danych dowodów.</div>`;
    }
    root.innerHTML = `<style>${STYL}</style>${tresc}`;
    root.querySelectorAll(".zakladki button").forEach(b =>
      b.addEventListener("click", () => { this._tab = +b.dataset.i; this._rysuj(); }));
  }

  _widok(id, n) {
    const lean = n.lean || {};
    const meta = [["Modalność", n.modalnosc], ["Podmiot", n.podmiot], ["Czynność", n.czynnosc]]
      .filter(([, v]) => v).map(([k, v]) => `<li><b>${k}:</b> ${esc(v)}</li>`).join("");
    const war = (n.warunki || []).length
      ? `<li><b>Warunki:</b> ${n.warunki.map(esc).join("; ")}</li>` : "";
    const przepis = `<p class="przepis">${esc(n.przepis)}</p>
      <blockquote>${esc(n.cytat)}</blockquote><ul class="meta">${meta}${war}</ul>`;

    const leanH = lean.kod
      ? `<p class="plik">${esc(lean.plik)}:${esc(lean.linia)}${lean.nazwa ? " – " + esc(lean.nazwa) : ""}</p>
         <pre><code>${kodHtml(lean.kod, lean.linia)}</code></pre>`
      : `<p class="pusto">Brak kodu Lean dla tej normy.</p>`;

    const kand = (this._dane.kandydaci || []).filter(k => k.a === id || k.b === id);
    const z3 = kand.length ? kand.map(k => {
      const sprz = k.klasa === "sprzecznosc";
      const inna = k.a === id ? k.b : k.a;
      const model = Object.entries(k.model || {}).map(([f, v]) =>
        `<li><span>${esc(f)}</span><span class="${v ? "tak" : "nie"}">${v ? "prawda" : "fałsz"}</span></li>`).join("");
      return `<div class="kand"><span class="plak${sprz ? " sprz" : ""}">${esc(String(k.klasa).replace(/_/g, " "))}</span>
        <div class="druga"><b>Druga norma:</b> ${esc(inna)}</div>
        ${model ? `<div class="pusto">Kontrprzykład:</div><ul class="model">${model}</ul>` : ""}</div>`;
    }).join("") : `<p class="pusto">Z3: brak sprzeczności z innymi normami pilota</p>`;

    const kol = [["Przepis", przepis], ["Lean", leanH], ["Z3", z3]];
    const t = this._tab;
    return `<div class="zakladki" role="tablist">${kol.map(([nz], i) =>
      `<button role="tab" data-i="${i}" aria-selected="${i === t}">${nz}</button>`).join("")}</div>
      <div class="siatka">${kol.map(([nz, h], i) =>
        `<section class="kol${i === t ? " aktywna" : ""}"><h3>${nz}</h3>${h}</section>`).join("")}</div>`;
  }
}
if (!customElements.get("dowod-trojka")) customElements.define("dowod-trojka", DowodTrojka);
