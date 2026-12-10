// <dowod-trojka> – dowód normy krok po kroku: Przepis → Lean → Z3. Refs #29
// API: el.dane = dowody.json; atrybut norma="kc-535-1"; metoda podswietl().
// Zdarzenie 'wybierz-norme' {detail:{id}} także z przycisku „druga norma”.
import { TOKENY, WSPOLNE, esc, ladnie, ikona, MODALNOSC, KLASY } from "./tokeny.js";

const STYL = `${TOKENY}${WSPOLNE}
:host{position:relative}
.korzen{position:relative;display:grid;gap:var(--sp-24)}
:focus:not(:focus-visible){outline:none}
.flash{position:absolute;inset:calc(var(--sp-8) * -1);border:2px solid var(--akcent);border-radius:var(--r-duzy);
  pointer-events:none;opacity:0;transition:opacity var(--dur-dlugi) var(--ease-wejscie)}
.korzen.swiec :focus:not(:focus-visible){outline:none}
.flash{opacity:1}

.gora{display:grid;gap:var(--sp-12)}
.tytul{font:600 var(--t-xl)/1.2 var(--font-ui);letter-spacing:-.01em}
.metadane{display:flex;flex-wrap:wrap;gap:var(--sp-8) var(--sp-24);align-items:center;color:var(--tekst-2);font-size:var(--t-sm)}
.metadane div{display:flex;align-items:center;gap:var(--sp-8)}
.metadane dt{color:var(--tekst-2)}
.metadane dd{color:var(--tekst);font-weight:500}

.zakladki{display:none}
.przeplyw{display:grid;grid-template-columns:minmax(0,1fr) var(--sp-24) minmax(0,1.4fr);align-items:start;row-gap:var(--sp-24)}
.lacznik.l2{grid-column:1/-1;margin:0;padding:0;justify-self:center;align-self:center;transform:rotate(90deg)}
.kol.z3kol{grid-column:1/-1}
.kol:nth-of-type(-n+2){position:sticky;top:var(--sp-24)}
.kol{min-width:0;padding:0;
  display:flex;flex-direction:column;gap:var(--sp-16)}
.lacznik{display:flex;justify-content:center;align-self:flex-start;margin-top:var(--sp-24);padding-top:var(--sp-4);color:var(--linia-mocna)}
.etap{display:flex;gap:var(--sp-12);align-items:flex-start;padding-bottom:var(--sp-16);border-bottom:1px solid var(--linia)}
.nr{flex:none;width:32px;height:32px;display:grid;place-items:center;border-radius:var(--r-pig);
  background:var(--studnia);color:var(--tekst);font:600 var(--t-sm)/1 var(--font-mono)}
.etap h4{font:600 var(--t-lg)/1.25 var(--font-ui)}
.etap p{color:var(--tekst-2);font-size:var(--t-base);margin-top:var(--sp-2)}

.cytat{position:relative}
.cytat .oq{display:block;height:44px;margin-bottom:var(--sp-4);font:600 48px/1 var(--font-szeryf);color:var(--linia-mocna);pointer-events:none}
.cytat blockquote{font:400 var(--t-xl)/1.45 var(--font-szeryf);text-wrap:pretty;overflow-wrap:anywhere}
.cytat blockquote::after{content:"”"}
.cytat figcaption{margin-top:var(--sp-12);color:var(--tekst-2);font-size:var(--t-sm)}
.fakty{display:grid;gap:var(--sp-8);font-size:var(--t-base);border-top:1px solid var(--linia);padding-top:var(--sp-16)}
.fakty div{display:grid;grid-template-columns:auto 1fr;gap:var(--sp-12);align-items:baseline}
.fakty dt{color:var(--tekst-2)}
.chipy{display:flex;flex-wrap:wrap;gap:var(--sp-4) var(--sp-8)}
.chipy span{font:400 var(--t-xs)/1.5 var(--font-mono);background:var(--studnia);padding:var(--sp-2) var(--sp-8);border-radius:var(--r-maly);overflow-wrap:anywhere}

.plikbar{display:flex;align-items:center;justify-content:space-between;gap:var(--sp-8);flex-wrap:wrap}
.plik{font:500 var(--t-xs)/1.4 var(--font-mono);color:var(--tekst-2);overflow-wrap:anywhere}
.kopiuj{display:inline-flex;align-items:center;gap:var(--sp-8);min-height:44px;padding:0 var(--sp-12);border:0;border-radius:var(--r-maly);
  background:var(--studnia);color:var(--tekst);font-size:var(--t-sm);font-weight:500;
  transition:background-color var(--dur-mikro) var(--ease-wejscie),transform var(--dur-mikro) var(--ease-wejscie)}
.kopiuj:hover{background:var(--akcent-tlo)}
.kopiuj:active{transform:scale(.97)}
.kopiuj.ok{background:var(--ok-tlo);color:var(--ok)}
.nazwa-lean{font:400 var(--t-xs)/1.4 var(--font-mono);color:var(--tekst-2)}
pre{margin:0;background:var(--studnia);border-radius:var(--r-sredni);padding:var(--sp-12) 0;overflow-x:auto;
  font:400 var(--t-xs)/1.7 var(--font-mono);tab-size:2}
pre:focus-visible{outline-offset:-2px}
.w{display:flex;min-width:0;padding-right:var(--sp-16)}
.n{flex:none;width:4ch;margin:0 var(--sp-12);text-align:right;color:var(--tekst-2);opacity:.75;user-select:none;font-variant-numeric:tabular-nums}
.t{white-space:pre-wrap;overflow-wrap:anywhere;min-width:0}
.kw{color:var(--syn-kw);font-weight:600}.ty{color:var(--syn-typ)}.st{color:var(--syn-str)}
.km{color:var(--syn-kom);font-style:italic}.li{color:var(--syn-num)}.op{color:var(--tekst-2)}

.kand{display:grid;gap:var(--sp-12)}
.kand{min-width:0;align-content:start}
.kandy{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(360px,100%),1fr));gap:var(--sp-40) var(--sp-24)}
.z3kol .etap{border-bottom:1px solid var(--linia)}
.werdykt{display:flex;gap:var(--sp-12);align-items:flex-start;padding:var(--sp-4) 0 var(--sp-4) var(--sp-12);
  border-left:3px solid var(--linia-mocna);color:var(--tekst-2)}
.werdykt strong{color:var(--tekst)}
.werdykt.sprz{border-left-color:var(--sprz)}.werdykt.sprz .ik{color:var(--sprz)}
.werdykt.poz{border-left-color:var(--poz)}.werdykt.poz .ik{color:var(--poz)}
.werdykt.ok{border-left-color:var(--ok)}.werdykt.ok .ik{color:var(--ok)}
.werdykt strong{display:block;font-size:var(--t-base);line-height:1.3}
.werdykt span{display:block;font-size:var(--t-base);margin-top:var(--sp-2)}
.werdykt .ik{margin-top:var(--sp-2)}
.inna{display:flex;align-items:center;gap:var(--sp-8);flex-wrap:wrap;font-size:var(--t-base);color:var(--tekst-2)}
.inna button{display:inline-flex;align-items:center;gap:var(--sp-8);min-height:44px;padding:0 var(--sp-12);border:0;border-radius:var(--r-maly);
  background:var(--akcent-tlo);color:var(--akcent);font-weight:600;font-size:var(--t-sm);
  transition:transform var(--dur-mikro) var(--ease-wejscie)}
.inna button:active{transform:scale(.97)}
.mod{display:flex;align-items:center;gap:var(--sp-8);font-size:var(--t-base);color:var(--tekst-2);flex-wrap:wrap}
.mod b{display:inline-flex;align-items:center;gap:var(--sp-4);color:var(--tekst);font-weight:600}
table{width:100%;border-collapse:collapse;font-size:var(--t-base)}
caption{text-align:left;color:var(--tekst-2);padding-bottom:var(--sp-8)}
th{text-align:left;font-weight:500;color:var(--tekst-2);padding:var(--sp-8) 0;border-bottom:1px solid var(--linia-mocna);font-size:var(--t-xs)}
td{padding:var(--sp-8) 0;border-bottom:1px solid var(--linia);vertical-align:middle}
td:first-child{font:400 var(--t-xs)/1.45 var(--font-mono);overflow-wrap:anywhere;padding-right:var(--sp-12)}
tr.fz{display:none}table.otwarte tr.fz{display:table-row}
.wiecej{display:inline-flex;align-items:center;gap:var(--sp-4);min-height:44px;padding:0;border:0;background:transparent;color:var(--tekst-2);font-size:var(--t-base);font-weight:500}
.wiecej:hover{color:var(--tekst)}
td:last-child,th:last-child{text-align:right;white-space:nowrap}
.tak,.nie{display:inline-flex;align-items:center;gap:var(--sp-4);padding:var(--sp-2) var(--sp-8) var(--sp-2) var(--sp-4);
  border-radius:var(--r-pig);font-size:var(--t-xs);font-weight:600}
.tak{background:var(--ok-tlo);color:var(--ok)}.nie{background:var(--studnia);color:var(--tekst-2)}
.pusto{color:var(--tekst-2);font-size:var(--t-base)}
.brak{display:flex;gap:var(--sp-12);align-items:center;padding:var(--sp-24);border-radius:var(--r-duzy);
  background:var(--pow);box-shadow:var(--cien-1);color:var(--tekst-2)}

@media (prefers-reduced-motion:no-preference){
  .korzen.nowa .kol{animation:wejscie var(--dur-dlugi) var(--ease-wejscie) backwards}
  .korzen.nowa .kol:nth-of-type(2){animation-delay:40ms}
  .korzen.nowa .kol:nth-of-type(3){animation-delay:80ms}
  @keyframes wejscie{from{opacity:0;transform:translateY(8px)}}
}
@media (max-width:719px){
  .kol:nth-of-type(-n+2){position:static}
  .tytul{font-size:var(--t-lg)}
  .zakladki{display:flex;width:100%}
  .zakladki button{flex:1;padding:0 var(--sp-4)}
  .przeplyw{display:block}
  .lacznik{display:none}
  .kol{display:none;padding:var(--sp-16)}
  .kol.aktywna{display:flex}
  .cytat blockquote{font-size:var(--t-lg)}
}`;

const KW = new Set(["def", "theorem", "lemma", "example", "structure", "inductive", "namespace", "end", "open", "import", "by",
  "where", "fun", "let", "in", "if", "then", "else", "match", "with", "instance", "abbrev", "noncomputable", "section",
  "variable", "deriving", "private", "protected", "at", "from", "have", "show", "exact", "simp", "decide", "rfl"]);
const TOK = /(\/-[\s\S]*?-\/|\/-.*$|--.*$)|("(?:[^"\\]|\\.)*")|(\b\d+\b)|([A-Za-z_][A-Za-z0-9_.']*)|(:=|=>|->|→|∀|∃|∧|∨|¬|≤|≥|≠|↔)|([\s\S])/gm;

// Podświetlanie Lean: tokenizer, a nie regexp po HTML-u; wszystko przechodzi przez esc().
function lean(kod, start) {
  const od = Number.isFinite(+start) ? +start : 1;
  let wKom = false;
  return String(kod ?? "").split("\n").map((linia, i) => {
    let h = "";
    if (wKom) {
      const k = linia.indexOf("-/");
      if (k < 0) h = `<span class="km">${esc(linia)}</span>`;
      else { h = `<span class="km">${esc(linia.slice(0, k + 2))}</span>`; linia = linia.slice(k + 2); wKom = false; }
    }
    if (!(wKom)) {
      let m; TOK.lastIndex = 0;
      while (linia && (m = TOK.exec(linia))) {
        const [t, kom, str, num, id, op] = m;
        if (kom) {
          h += `<span class="km">${esc(kom)}</span>`;
          if (kom.startsWith("/-") && !kom.endsWith("-/")) wKom = true;
        } else if (str) h += `<span class="st">${esc(str)}</span>`;
        else if (num) h += `<span class="li">${esc(num)}</span>`;
        else if (id) h += KW.has(id) ? `<span class="kw">${esc(id)}</span>`
          : /^[A-Z]/.test(id) ? `<span class="ty">${esc(id)}</span>` : esc(id);
        else if (op) h += `<span class="op">${esc(op)}</span>`;
        else h += esc(t);
      }
    }
    return `<span class="w"><span class="n">${od + i}</span><span class="t">${h || " "}</span></span>`;
  }).join("");
}

const ETAPY = [
  ["Przepis", "Tekst ustawy"],
  ["Lean 4", "Formalizacja w Lean 4"],
  ["Z3", "Sprawdzenie solverem Z3"],
];

class DowodTrojka extends HTMLElement {
  static get observedAttributes() { return ["norma"]; }
  constructor() {
    super();
    this._dane = null;
    this._tab = 0;
    this._ostatnia = null;
    this._t = null;
    this.attachShadow({ mode: "open" });
    const r = this.shadowRoot;
    r.addEventListener("click", e => this._klik(e));
    r.addEventListener("keydown", e => this._klaw(e));
  }
  get dane() { return this._dane; }
  set dane(v) { this._dane = v; this._rysuj(); }
  connectedCallback() { this._rysuj(); }
  attributeChangedCallback(_n, stara, nowa) { if (stara !== nowa) this._rysuj(); }

  podswietl() {
    const k = this.shadowRoot.querySelector(".korzen");
    if (!k) return;
    k.classList.add("swiec");
    clearTimeout(this._swiec);
    this._swiec = setTimeout(() => k.classList.remove("swiec"), 1400);
  }

  _klik(e) {
    const z = e.target.closest?.("[data-tab],[data-kopiuj],[data-id],[data-fz]");
    if (!z) return;
    if (z.dataset.tab != null) this._ustawTab(+z.dataset.tab, false);
    else if (z.dataset.kopiuj != null) this._kopiuj(z);
    else if (z.dataset.fz != null) {
      const tab = z.closest(".kand").querySelector("table");
      const otw = tab.classList.toggle("otwarte");
      z.setAttribute("aria-expanded", String(otw));
      z.querySelector(".lt").textContent = otw ? "Ukryj fałszywe fakty" : z.dataset.et;
    }
    else if (z.dataset.id) {
      this.setAttribute("norma", z.dataset.id);
      this.dispatchEvent(new CustomEvent("wybierz-norme", { detail: { id: z.dataset.id }, bubbles: true, composed: true }));
    }
  }

  _klaw(e) {
    const tab = e.target.closest?.('[role="tab"]');
    if (!tab) return;
    const n = ETAPY.length;
    let i = +tab.dataset.tab;
    if (e.key === "ArrowRight") i = (i + 1) % n;
    else if (e.key === "ArrowLeft") i = (i + n - 1) % n;
    else if (e.key === "Home") i = 0;
    else if (e.key === "End") i = n - 1;
    else return;
    e.preventDefault();
    this._ustawTab(i, true);
  }

  _ustawTab(i, fokus) {
    this._tab = i;
    const r = this.shadowRoot;
    r.querySelectorAll('[role="tab"]').forEach(b => {
      const sel = +b.dataset.tab === i;
      b.setAttribute("aria-selected", String(sel));
      b.tabIndex = sel ? 0 : -1;
      if (sel && fokus) b.focus();
    });
    r.querySelectorAll(".kol").forEach((s, k) => s.classList.toggle("aktywna", k === i));
  }

  async _kopiuj(btn) {
    const kod = this._dane?.normy?.[this.getAttribute("norma")]?.lean?.kod ?? "";
    let udane = false;
    try { await navigator.clipboard.writeText(kod); udane = true; } catch {
      try {
        const ta = document.createElement("textarea");
        ta.value = kod; ta.style.position = "fixed"; ta.style.opacity = "0";
        document.body.append(ta); ta.select(); udane = document.execCommand("copy"); ta.remove();
      } catch { udane = false; }
    }
    const tekst = btn.querySelector(".kt");
    const live = this.shadowRoot.querySelector("[data-live]");
    btn.classList.toggle("ok", udane);
    tekst.textContent = udane ? "Skopiowano" : "Nie udało się";
    if (live) live.textContent = udane ? "Kod Lean skopiowany do schowka" : "Nie udało się skopiować kodu";
    clearTimeout(this._t);
    this._t = setTimeout(() => { btn.classList.remove("ok"); tekst.textContent = "Kopiuj"; if (live) live.textContent = ""; }, 1500);
  }

  _rysuj() {
    const root = this.shadowRoot;
    const id = this.getAttribute("norma");
    let tresc;
    if (!this._dane) tresc = this._brak("Brak danych dowodów (ustaw właściwość .dane).");
    else if (!id) tresc = this._brak("Nie wskazano normy (atrybut norma).");
    else {
      const n = (this._dane.normy || {})[id];
      tresc = n ? this._widok(id, n) : this._brak(`Nie znaleziono normy „${esc(id)}” w danych dowodów.`);
    }
    const nowa = id !== this._ostatnia;
    this._ostatnia = id;
    root.innerHTML = `<style>${STYL}</style>${tresc}`;
    const k = root.querySelector(".korzen");
    if (k && nowa) { k.classList.add("nowa"); setTimeout(() => k.classList.remove("nowa"), 700); }
  }

  _brak(txt) { return `<div class="brak" role="status">${ikona("szukaj", 24)}<span>${txt}</span></div>`; }

  _widok(id, n) {
    const lean_ = n.lean || {};
    const mod = MODALNOSC[n.modalnosc];
    const modH = mod
      ? `<span class="plak">${ikona(mod.ikona, 14)}${esc(mod.pelnie)} – ${esc(mod.krotko.toLowerCase())}</span>`
      : `<span class="plak">${esc(n.modalnosc || "brak")}</span>`;
    const gora = `<header class="gora">
      <h3 class="tytul">${esc(n.przepis)}</h3>
      <dl class="metadane">
        <div><dt>Podmiot</dt><dd>${esc(ladnie(n.podmiot) || "–")}</dd></div>
        <div><dt>Modalność</dt><dd>${modH}</dd></div>
      </dl></header>`;

    const war = (n.warunki || []).length
      ? `<div><dt>Warunki</dt><dd class="chipy">${n.warunki.map(w => `<span>${esc(w)}</span>`).join("")}</dd></div>` : "";
    const przepis = `<figure class="cytat"><span class="oq" aria-hidden="true">„</span>
        <blockquote>${esc(n.cytat)}</blockquote><figcaption>${esc(n.przepis)}</figcaption></figure>
      <dl class="fakty"><div><dt>Czynność</dt><dd>${esc(ladnie(n.czynnosc) || "–")}</dd></div>${war}</dl>`;

    const leanH = lean_.kod
      ? `<div class="plikbar"><span class="plik">${esc(lean_.plik)}:${esc(lean_.linia)}</span>
           <button type="button" class="kopiuj" data-kopiuj>${ikona("kopiuj", 16)}<span class="kt">Kopiuj</span></button></div>
         ${lean_.nazwa ? `<p class="nazwa-lean">${esc(lean_.nazwa)}</p>` : ""}
         <pre tabindex="0" aria-label="Kod Lean ${esc(lean_.nazwa || "")}"><code>${lean(lean_.kod, lean_.linia)}</code></pre>
         <span class="sr" role="status" aria-live="polite" data-live></span>`
      : `<p class="pusto">Brak kodu Lean dla tej normy.</p>`;

    const kand = (this._dane.kandydaci || []).filter(k => k.a === id || k.b === id);
    const z3 = kand.length ? `<div class="kandy">${kand.map(k => this._kand(k, id)).join("")}</div>`
      : `<div class="werdykt ok">${ikona("tarcza", 22)}<div><strong>Brak kolizji wskazanej przez Z3</strong>
          <span>Ta norma nie tworzy pary kandydatów z żadną inną normą pilota.</span></div></div>`;

    const kol = [przepis, leanH, z3];
    const t = this._tab;
    const nagl = (i) => `<div class="etap"><span class="nr">${i + 1}</span>
      <div><h4>${ETAPY[i][0]}</h4><p>${ETAPY[i][1]}</p></div></div>`;
    const sekcje = kol.map((h, i) => `<section class="kol${i === 2 ? " z3kol" : ""}${i === t ? " aktywna" : ""}" id="p${i}" role="tabpanel" aria-labelledby="t${i}">${nagl(i)}${h}</section>`);
    const lacz = `<div class="lacznik" aria-hidden="true">${ikona("strzalka", 24)}</div>`;
    return `<div class="korzen"><span class="flash"></span>${gora}
      <div class="zakladki segment" role="tablist" aria-label="Etapy dowodu">${ETAPY.map(([nz], i) =>
        `<button type="button" role="tab" id="t${i}" aria-controls="p${i}" data-tab="${i}" aria-selected="${i === t}" tabindex="${i === t ? 0 : -1}">${i + 1}. ${nz}</button>`).join("")}</div>
      <div class="przeplyw">${sekcje[0]}${lacz}${sekcje[1]}${lacz.replace('class="lacznik"', 'class="lacznik l2"')}${sekcje[2]}</div></div>`;
  }

  _kand(k, id) {
    const kl = KLASY[k.klasa] || { etykieta: ladnie(k.klasa), css: "", ikona: "pozorna", opis: "" };
    const inna = k.a === id ? k.b : k.a;
    const mm = Array.isArray(k.modalnosci) ? k.modalnosci : [];
    const [m1, m2] = k.a === id ? [mm[0], mm[1]] : [mm[1], mm[0]];
    const lbl = m => MODALNOSC[m] ? `<b>${ikona(MODALNOSC[m].ikona, 14)}${esc(MODALNOSC[m].krotko)}</b>` : "";
    const wiersze = Object.entries(k.model || {}).sort((a, b) => (b[1] ? 1 : 0) - (a[1] ? 1 : 0)).map(([f, v]) =>
      `<tr${v ? "" : ' class="fz"'}><td>${esc(ladnie(f))}</td><td><span class="${v ? "tak" : "nie"}">${ikona(v ? "ok" : "x", 14)}${v ? "prawda" : "fałsz"}</span></td></tr>`).join("");
    const nf = Object.values(k.model || {}).filter(v => !v).length;
    const nazwaInnej = (this._dane.normy?.[inna]?.przepis) || inna;
    return `<article class="kand">
      <div class="werdykt ${kl.css}">${ikona(kl.ikona, 22)}<div><strong>${esc(kl.etykieta)}</strong><span>${esc(kl.opis)}</span></div></div>
      ${m1 && m2 ? `<div class="mod">${lbl(m1)}${ikona("wymiana", 16)}${lbl(m2)}<span>(ta norma ⇄ druga)</span></div>` : ""}
      <div class="inna"><span>Druga norma</span>
        <button type="button" data-id="${esc(inna)}">${esc(nazwaInnej)} <span class="mono">${esc(inna)}</span>${ikona("strzalka", 16)}</button></div>
      ${wiersze ? `<table><caption>Kontrprzykład: wartościowanie faktów znalezione przez Z3</caption>
        <thead><tr><th scope="col">Fakt</th><th scope="col">Wartość</th></tr></thead><tbody>${wiersze}</tbody></table>${nf ? `<button type="button" class="wiecej" data-fz data-et="Pokaż fałszywe fakty (${nf})" aria-expanded="false"><span class="lt">Pokaż fałszywe fakty (${nf})</span>${ikona("szewron", 16)}</button>` : ""}` : ""}
      ${k.lean_konflikt ? `<p class="pusto">Lean: <span class="mono">${esc(k.lean_konflikt)}</span></p>` : ""}
    </article>`;
  }
}
if (!customElements.get("dowod-trojka")) customElements.define("dowod-trojka", DowodTrojka);
