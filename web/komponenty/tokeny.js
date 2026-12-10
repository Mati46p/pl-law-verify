// Tokeny wspólne dla <dowod-trojka> i <galeria-sprzecznosci>. Refs #29
// TOKENY = custom properties na :host (jasny + ciemny przez prefers-color-scheme).
// WSPOLNE = reset, focus, plakietki, segmented control, reduced-motion.
// Fonty (Source Serif 4, JetBrains Mono) ładuje strona; tu tylko fallbacki.

export const TOKENY = `
:host{
  color-scheme:light dark;
  --tlo:#f7f5f0;--pow:#fcfbf8;--studnia:#eeebe3;
  --tekst:#1d1c1a;--tekst-2:#5a5750;--linia:#d8d3c7;--linia-mocna:#b9b3a4;
  --akcent:#3a3fa8;--na-akcent:#ffffff;--akcent-tlo:#e4e5f5;
  --sprz:#a3261f;--sprz-tlo:#f7e1de;
  --poz:#74500a;--poz-tlo:#f5e9cf;
  --ok:#1d6b3a;--ok-tlo:#dcefe2;
  --syn-kw:#6b2fb5;--syn-typ:#0b6270;--syn-str:#85470a;--syn-kom:#66625a;--syn-num:#a03a1e;
  --cien-1:0 0 0 1px rgb(60 52 30 / .10),0 1px 2px rgb(60 52 30 / .06);
  --cien-2:0 0 0 1px rgb(60 52 30 / .12),0 14px 28px -10px rgb(60 52 30 / .22);
  --sp-2:2px;--sp-4:4px;--sp-8:8px;--sp-12:12px;--sp-16:16px;--sp-24:24px;--sp-40:40px;--sp-64:64px;--sp-96:96px;--sp-144:144px;
  --r-maly:6px;--r-sredni:10px;--r-duzy:16px;--r-pig:999px;
  --dur-mikro:120ms;--dur-krotki:220ms;--dur-dlugi:420ms;
  --ease-wejscie:cubic-bezier(0.16,1,0.3,1);--ease-wyjscie:cubic-bezier(0.7,0,0.84,0);
  --font-szeryf:"Source Serif 4","Source Serif Pro",Georgia,"Times New Roman",serif;
  --font-mono:"JetBrains Mono",ui-monospace,"Cascadia Mono",Consolas,monospace;
  --font-ui:system-ui,-apple-system,"Segoe UI",Roboto,sans-serif;
  --t-xs:13px;--t-sm:14px;--t-base:16px;--t-lg:18px;--t-xl:24px;--t-2xl:32px;--t-3xl:48px;
  display:block;color:var(--tekst);font:400 var(--t-base)/1.55 var(--font-ui);box-sizing:border-box;
}
@media (prefers-color-scheme:dark){
  :host{
    --tlo:#15171a;--pow:#1c1f23;--studnia:#101215;
    --tekst:#e9e7e1;--tekst-2:#a9a69d;--linia:#2e3238;--linia-mocna:#454a52;
    --akcent:#a3a8f5;--na-akcent:#15171a;--akcent-tlo:#262a4a;
    --sprz:#ff9d94;--sprz-tlo:#3d1f1d;
    --poz:#e8bf6a;--poz-tlo:#3a2f14;
    --ok:#7fd39c;--ok-tlo:#17301f;
    --syn-kw:#c9a4ff;--syn-typ:#6fd0e0;--syn-str:#e8b873;--syn-kom:#8f8c83;--syn-num:#ff9f85;
    --cien-1:0 0 0 1px rgb(255 255 255 / .07),0 1px 2px rgb(0 0 0 / .4);
    --cien-2:0 0 0 1px rgb(255 255 255 / .12),0 16px 32px -10px rgb(0 0 0 / .65);
  }
}
`;

export const WSPOLNE = `
*,*::before,*::after{box-sizing:border-box}
button{font:inherit;color:inherit;cursor:pointer;margin:0}
h2,h3,h4,p,figure,blockquote,dl,dd,ul{margin:0;padding:0}
ul{list-style:none}
.ik{flex:none;display:inline-block;vertical-align:middle}
.mono{font-family:var(--font-mono)}
.sr{position:absolute;width:1px;height:1px;overflow:hidden;clip-path:inset(50%);white-space:nowrap}
:focus-visible{outline:2px solid var(--akcent);outline-offset:2px}
.plak{display:inline-flex;align-items:center;gap:var(--sp-4);padding:var(--sp-4) var(--sp-12) var(--sp-4) var(--sp-8);
  border-radius:var(--r-pig);font-size:var(--t-xs);font-weight:600;line-height:1.3;
  background:var(--studnia);color:var(--tekst-2)}
.plak.sprz{background:var(--sprz-tlo);color:var(--sprz)}
.plak.poz{background:var(--poz-tlo);color:var(--poz)}
.plak.ok{background:var(--ok-tlo);color:var(--ok)}
.segment{display:inline-flex;gap:var(--sp-4);padding:var(--sp-4);background:var(--studnia);border-radius:var(--r-sredni)}
.segment button{min-height:44px;padding:0 var(--sp-16);border:0;border-radius:var(--r-maly);background:transparent;
  color:var(--tekst-2);font-weight:500;font-size:var(--t-sm);
  transition:background-color var(--dur-mikro) var(--ease-wejscie),color var(--dur-mikro) var(--ease-wejscie)}
.segment button:hover{color:var(--tekst)}
.segment button[aria-pressed="true"],.segment button[aria-selected="true"]{background:var(--akcent);color:var(--na-akcent)}
@media (prefers-reduced-motion:reduce){
  *,*::before,*::after{animation:none!important;transition-duration:.01ms!important;scroll-behavior:auto!important}
}
`;

export const esc = s => String(s ?? "").replace(/[&<>"']/g, c =>
  ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));

export const ladnie = s => String(s ?? "").replace(/_/g, " ");

// Ikony: inline SVG, jeden zestaw, kreska 2 px, siatka 24.
const SCIEZKI = {
  kopiuj: '<rect x="9" y="9" width="12" height="12" rx="2"/><path d="M5 15V5a2 2 0 0 1 2-2h10"/>',
  ok: '<path d="M5 12.5l4.5 4.5L19 7.5"/>',
  x: '<path d="M6 6l12 12M18 6L6 18"/>',
  strzalka: '<path d="M4 12h15M13 6l6 6-6 6"/>',
  wymiana: '<path d="M4 8h15M15 4l4 4-4 4M20 16H5M9 12l-4 4 4 4"/>',
  obowiazek: '<circle cx="12" cy="12" r="9"/><path d="M12 7.5v5.5M12 16.2v.3"/>',
  uprawnienie: '<circle cx="12" cy="12" r="9"/><path d="M8 12.5l3 3 5-6"/>',
  zakaz: '<circle cx="12" cy="12" r="9"/><path d="M5.6 5.6l12.8 12.8"/>',
  sprzecznosc: '<path d="M8.3 3h7.4L21 8.3v7.4L15.7 21H8.3L3 15.7V8.3z"/><path d="M9 9l6 6M15 9l-6 6"/>',
  pozorna: '<circle cx="12" cy="12" r="9"/><path d="M12 11v5.5M12 7.8v.3"/>',
  tarcza: '<path d="M12 3l8 3v6c0 4.5-3.2 7.8-8 9-4.8-1.2-8-4.5-8-9V6z"/><path d="M8.5 12l2.5 2.5 4.5-5"/>',
  szukaj: '<circle cx="11" cy="11" r="6.5"/><path d="M16 16l4.5 4.5"/>',
  szewron: '<path d="M6 9l6 6 6-6"/>',
  wszystkie: '<rect x="4" y="4" width="7" height="7" rx="1.5"/><rect x="13" y="4" width="7" height="7" rx="1.5"/><rect x="4" y="13" width="7" height="7" rx="1.5"/><rect x="13" y="13" width="7" height="7" rx="1.5"/>',
};

export const ikona = (nazwa, r = 18) =>
  `<svg class="ik" width="${r}" height="${r}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true" focusable="false">${SCIEZKI[nazwa] || ""}</svg>`;

export const MODALNOSC = {
  obowiazek: { krotko: "Musi", pelnie: "Obowiązek", ikona: "obowiazek" },
  uprawnienie: { krotko: "Może", pelnie: "Uprawnienie", ikona: "uprawnienie" },
  zakaz: { krotko: "Nie może", pelnie: "Zakaz", ikona: "zakaz" },
};

export const KLASY = {
  sprzecznosc: { etykieta: "Sprzeczność", css: "sprz", ikona: "sprzecznosc", opis: "Z3 wskazał parę norm, które nie mogą obowiązywać jednocześnie." },
  pozorna_lex_specialis: { etykieta: "Pozorna – lex specialis", css: "poz", ikona: "pozorna", opis: "Kolizja tylko na pozór: norma szczególna wyłącza ogólną." },
  pozorna_wyjatek: { etykieta: "Pozorna – wyjątek", css: "poz", ikona: "pozorna", opis: "Kolizja tylko na pozór: jedna norma jest wyjątkiem od drugiej." },
};
