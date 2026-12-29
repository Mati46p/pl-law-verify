"""HTML aktu -> plik Lean z jednostkami, odeslaniami i twierdzeniami sprawdzanymi przez jadro.

Uzycie: python tools/gen_lean.py data/html/2024_1061.html --eli DU/2024/1061 [--title "..."]
Wynik: PlLaw/Acts/DU_RRRR_POZ.lean
  - `act`: odeslania poprawne + twierdzenie `refs_valid` (kazde wskazuje istniejaca jednostke),
  - `faults`: odeslania do nieistniejacych jednostek + twierdzenie `faults_broken`.
"""
import argparse
import html as html_lib
import json
import re
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from check_refs import adres, artykuly_przejsciowe, norm, PRZEJSCIOWY_SCISLE_RE, przejsciowy, w_rozdziale_przejsciowym  # noqa: E402
from cel_w_zrodle import bez_kresek, rozbij_zakres  # noqa: E402
from parse_act import KONCOWE_RE, parsuj, rodzice  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parent.parent
POZIOMY = ("art.", "ust.", "pkt", "lit.")
KIND = {1: "art", 2: "ust", 3: "pkt", 4: "lit"}


def tekst_adresu(a: tuple) -> str:
    return " ".join(f"{dict(zip(('art', 'ust', 'pkt', 'lit'), POZIOMY))[k]} {n}" for k, n in a)


def lean_str(s: str) -> str:
    return json.dumps(s, ensure_ascii=False)


def bezpieczny_komentarz(s: str) -> str:
    """Tekst do komentarza Lean: bez zamkniecia `-/` i znakow sterujacych."""
    s = re.sub(r"[\x00-\x1f\x7f]", " ", s)
    return s.replace("-/", "- /").replace("/-", "/ -")


OCR_NOTKA_RE = re.compile(r"\[Strona[^\]]*?PDF jest skanem.*?(?:\]|$)", re.S)


def czysc_cytat(tekst: str, ucieta_lewo: bool = True, ucieta_prawo: bool = True) -> str:
    """Usuwa notki OCR, przycina do granicy slowa i dodaje wielokropek po stronie uciętej.

    Okno +-80 znakow tnie slowa na obu krancach; cytat krotki (< 100 znakow) uznajemy za cały."""
    t = re.sub(r"\s+", " ", OCR_NOTKA_RE.sub(" ", tekst)).strip()
    if len(t) < 100:
        return t
    if ucieta_lewo and t[:1].isalnum() and " " in t:
        t = "… " + t.split(" ", 1)[1]
    if ucieta_prawo and t[-1:].isalnum() and " " in t:
        t = t.rsplit(" ", 1)[0] + " …"
    return t


def wycinek(tekst: str, fragment: str) -> str:
    """Cytat +-80 znakow wokol fragmentu w tekscie jednostki, przyciety do granic slow."""
    m = re.match(r"art\. (\S+) \(z: (.*)\)$", fragment, re.S)
    szukane = m[2] if m else fragment
    poz = tekst.find(szukane)
    if poz < 0:
        poz = 0
    p, k = max(0, poz - 80), poz + len(szukane) + 80
    return czysc_cytat(tekst[p:k], ucieta_lewo=p > 0, ucieta_prawo=k < len(tekst))


POMINIETY_RE = re.compile(r"^Art\.\s*\S+\s*\(\s*pominięt[aey]\s*\)", re.I)
ZAKRES_UCHYLONY_RE = re.compile(r"(?:^|-)arti_(\d+)-(\d+)$")


def numery_artykulow(wlasne: list, zakresy: dict[int, int] | None = None) -> tuple[list[int], str | None]:
    """Numery glowne artykulow aktu (rosnaco) i powod, dla ktorego numeracji nie badamy (albo None).

    Numer glowny to czysta liczba: art. 5a i art. 152^6 nie sa ani luka, ani wypelnieniem.
    Luki badamy tylko w akcie z jedna ciagla numeracja: numery glowne w kolejnosci tekstu musza
    byc scisle rosnace. Akt z czesciami o osobnej numeracji (numer wraca do 1) albo z dublami
    dostaje pusta liste i powod, zamiast falszywych luk. Poczatek numeracji > 1 nie jest luka.
    `zakresy` ({lo: hi}): zbiorcza jednostka "Art. 3-9. (uchylone)" (id `arti_3-9`) pokrywa numery lo..hi,
    wiec nie zostawia luki (#77); bez tego adres widzi tylko "3", a 4..9 wygladaja na brakujace."""
    glowne = []
    for a in wlasne:
        if len(a) == 1 and re.fullmatch(r"\d+", a[0][1]):
            n = int(a[0][1])
            glowne.extend(range(n, max(n, (zakresy or {}).get(n, n)) + 1))
    if any(x >= y for x, y in zip(glowne, glowne[1:])):
        return [], "numeracja nieciagla (czesci z osobna numeracja albo dubel): luk nie badamy"
    return glowne, None


def luki(nums: list[int]) -> list[tuple[int, int]]:
    """Dokladnie to, co liczy `gapList` w Basic.lean: pary kolejnych numerow roznych o wiecej niz 1."""
    return [(a, b) for a, b in zip(nums, nums[1:]) if a + 1 < b]


_NAGLOWEK = r"(?:dział|rozdział|oddział|tytuł|księga|część)"
_KONIEC_MOCY = r"(?:uchyl|skreśl|pomini|utraci|wygas)"
# naglowek uchylony w calosci: "Rozdział 5 (uchylony)", "DZIAŁ JEDENASTY (uchylony)", "(Rozdział 3 – uchylony)",
# "DZIAŁ XIV (zawierający art. 295^1 – uchylony)"; miedzy naglowkiem a nawiasem moze stac tytul, ale nie inny artykul
BLOK_UCHYLONY_RE = re.compile(
    rf"\b{_NAGLOWEK}\s+[\w^]+(?:(?!\bArt\.)[^()]){{0,200}}\(\s*(?:zawierając[^)]*?)?{_KONIEC_MOCY}"
    rf"|\(\s*{_NAGLOWEK}\s+[^()]{{1,80}}?[–-]\s*{_KONIEC_MOCY}", re.I)


def zgubiony_numer(cel: tuple, istniejace: set) -> bool:
    """Czy brakujacy poziom celu lezy w srodku numeracji rodzenstwa ("pkt 1", gdy art. 47k zaczyna sie od pkt 8). Prawodawca
    uchylonej jednostki nie usuwa bez sladu, wiec dziura bez "(uchylony)" to zgubiony odczyt, nie bledne odeslanie (#123)."""
    i = next((i for i in range(1, len(cel) + 1) if cel[:i] not in istniejace), None)
    if i is None:
        return False
    poziom, n = cel[i - 1]
    inne = {a[i - 1][1] for a in istniejace if len(a) == i and a[:-1] == cel[:i - 1] and a[-1][0] == poziom}
    if n.isdigit():
        return any(int(x) > int(n) for x in inne if x.isdigit())
    return len(n) == 1 and n.isalpha() and any(len(x) == 1 and x.isalpha() and x > n for x in inne)


def luki_wyjasnione(html: str, pary: list[tuple[int, int]]) -> list[tuple[int, int]]:
    """Luki, ktore tlumaczy sam tekst: miedzy art. lo i art. hi stoi uchylony rozdzial/dzial albo adnotacja o brakujacym
    artykule ("art. 11 skreśla się", "art. 2 i 3 skreślony"). To nie jest wada numeracji (Refs #123)."""
    wynik = []
    if not pary:
        return wynik
    surowy = pathlib.Path(html).read_text(encoding="utf-8", errors="replace")
    for lo, hi in pary:
        od = [m.end() for m in re.finditer(rf'id="(?:[^"]*-)?arti_{lo}"', surowy)]
        do = [m.start() for m in re.finditer(rf'id="(?:[^"]*-)?arti_{hi}"', surowy) if od and m.start() > od[-1]]
        if not do:
            continue
        t = re.sub(r"\s+", " ", html_lib.unescape(re.sub(r"<[^>]*>", " ", surowy[od[-1]:do[0]])))
        adnotacja = rf"\bart\.\s*(?:\d+\s*(?:,|i|oraz|[-–])\s*)*{lo + 1}\b[^.;]{{0,60}}?{_KONIEC_MOCY}"
        # "w ustawie X art. 5 skreśla się" zmienia cudza ustawe i wlasnej luki nie tlumaczy
        wlasna = any(not re.search(r"\bw\s+(?:ustaw|dekre|rozporządz)[^.;]*(?:\.\s*(?:[a-z(]|\d)[^.;]*)*$", t[max(0, m.start() - 300):m.start()], re.I)
                     for m in re.finditer(adnotacja, t, re.I))
        if BLOK_UCHYLONY_RE.search(t) or wlasna:
            wynik.append((lo, hi))
    return wynik


def adres_z_tekstu(t: str) -> tuple:
    """'art. 8 ust. 1 pkt 2' -> (('art','8'),('ust','1'),('pkt','2')); numery znormalizowane jak adresy aktu."""
    kl = {"art.": "art", "ust.": "ust", "pkt": "pkt", "lit.": "lit"}
    return tuple((kl[k], norm(v)) for k, v in re.findall(r"(art\.|ust\.|pkt|lit\.)\s+(\S+)", t))


def held_twierdzenie() -> list[str]:
    """Twierdzenie `held_faults`: fakty z wyrokow TK (poza `Act.sound`: to wiedza zewnetrzna, nie wada tekstu)."""
    return ["/-- Wyroki TK: każda jednostka z `heldUnits` istnieje, nie jest uchylona i jest w `act.held`;",
            "każde odesłanie z `heldRefs` wskazuje taką jednostkę. Poza `Act.sound` (fakt zewnętrzny). -/",
            "theorem held_faults : (∀ n ∈ heldUnits, act.heldFault n) ∧ (∀ r ∈ heldRefs, act.heldRef r) :=",
            "  ⟨by decide +kernel, by decide +kernel⟩"]


def sound_or_faults(wlasne, duble, sa_zle, sa_martwe, sa_luki=False):
    """Twierdzenie `sound_or_faults`: akt poprawny (`Act.sound`) albo jawne wyliczenie usterek."""
    sound = "act.sound own faults deadFaults"
    if not (duble or sa_zle or sa_martwe or sa_luki):
        return ["/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/",
                f"theorem sound_or_faults : {sound} :=",
                "  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)"]
    wyl = ["(∀ r ∈ faults, act.broken r)", "(∀ r ∈ deadFaults, act.deadRef r)"]
    dowody = ["faults_broken", "dead_faults"]
    if sa_luki:
        wyl.append("(∀ g ∈ act.gaps, act.gapAt g)")
        dowody.append("gaps_real")
    for k, a in enumerate(duble):
        wyl.append(f"own[{wlasne.index(a)}]! = own[{wlasne.index(a, wlasne.index(a) + 1)}]!")
        dowody.append(f"dup_{k}")
    return ["/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/",
            f"theorem sound_or_faults : ¬ {sound} ∧ " + " ∧ ".join(wyl) + " :=",
            f"  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),",
            "   " + ", ".join(dowody) + "⟩"]


def generuj(html: str, eli: str, title: str) -> tuple[str, int, int]:
    kod, dobre, zle, _, _ = generuj_pelny(html, eli, title)
    return kod, dobre, zle


def generuj_pelny(html: str, eli: str, title: str,
                  duble_out: list | None = None,
                  luki_out: list | None = None,
                  held: list | None = None,
                  held_out: list | None = None,
                  w: dict | None = None,
                  regula_out: list | None = None,
                  held_pominiete: list | None = None) -> tuple[str, int, int, list[dict], list[dict]]:
    """Jak `generuj`, plus listy usterek prawa: do nieistniejacych i do uchylonych jednostek.
    `duble_out` (opcjonalna lista) dostaje pary (k, [id_html...]) dla kazdego twierdzenia `dup_k`.
    `luki_out` (opcjonalna lista) dostaje {"przepis", "cytat"} dla kazdej luki w numeracji artykulow.
    `held` = wpisy wyrokow TK dla aktu ({"adres", "wyrok", "sygnatura", "utrata_mocy", "cytat", ...});
    `w` = gotowy wynik parsuj(html), gdy wolajacy juz go ma.
    `held_out` dostaje usterki {"rodzaj": "uznany_niezgodny"|"odeslanie_do_niezgodnego", "przepis", "cytat", "dopasowanie"}.
    `regula_out` dostaje znaleziska, ktore zdejmuje regula (#126): odeslania do uchylonych z przepisow koncowych i przejsciowych
    oraz wpisy TK z `held_pominiete` (pole "pominiety"); kazde z polem "regula". Kodu Lean nie zmieniaja."""
    w = w or parsuj(html)
    teksty = {j["id"]: j["tekst"] for j in w["jednostki"]}
    numery: dict[tuple, int] = {}

    def nr(a: tuple) -> int:
        return numery.setdefault(a, len(numery))

    # adres = krotka par (poziom, numer), np. (("art","5"),("pkt","1")); poziom chroni przed
    # pomyleniem "art. 5 § 1" z "art. 5 pkt 1", gdy artykul nie ma ustepow
    def oznacz(wartosci) -> tuple:
        return tuple((k, norm(v)) for k, v in zip(("art", "ust", "pkt", "lit"), wartosci) if v is not None)

    def src(jid: str) -> tuple:
        # sufiks "~k" (kolejne wystapienie tego samego id ISAP, #77) nie jest czescia adresu: dubel ma ten sam adres
        return oznacz(adres(re.sub(r"~\d+(?=-|$)", "", jid)))

    istniejace = set()
    zakresy: dict[int, int] = {}  # zbiorcze "Art. 3-9. (uchylone)": lo -> hi (#77)
    wlasne = []  # adres kazdej jednostki art./ust./pkt/lit. z osobna, w kolejnosci tekstu
    id_adresu: dict[tuple, list] = {}  # id_html jednostek o danym adresie (dla `dup_k`)
    lacznie: dict[tuple, int] = {}  # ile jednostek ma dany adres
    uchyl: dict[tuple, int] = {}    # ile z nich to "(uchylony)"; uchylony tylko, gdy wszystkie
    bez_numeru = []  # jednostki, ktorym zrodlowy HTML nie nadal numeru (np. "arti_263-para_")
    for j in w["jednostki"]:
        if re.search(r"(?:^|-)zal_", j["id"]):
            continue  # jednostki zalacznika ("zal_1-pint_1"): ich numeracja jest osobna, nie wchodzi do adresow tresci aktu
        if re.search(r"_(-|$)", j["id"]):
            bez_numeru.append(j["id"])
            continue
        a = src(j["id"])
        if j["rodzaj"] in ("art", "ust", "pkt", "lit") and a and a[0][0] == "art":
            wlasne.append(a)
            zr = ZAKRES_UCHYLONY_RE.search(j["id"]) if j["rodzaj"] == "art" else None
            if zr:
                zakresy[int(zr[1])] = int(zr[2])
            id_adresu.setdefault(a, []).append(j["id"])
            nr(a)  # numeracja w kolejnosci tekstu: bez dubli lista `own` jest scisle rosnaca
        for i in range(1, len(a) + 1):
            istniejace.add(a[:i])
        if j["rodzaj"] in ("art", "ust", "pkt", "lit") and a and a[0][0] == "art":
            lacznie[a] = lacznie.get(a, 0) + 1
            uchyl[a] = uchyl.get(a, 0) + (1 if j.get("uchylona") else 0)
    for a in sorted(istniejace):
        nr(a)

    uchylone = {a for a, n in uchyl.items() if n and n == lacznie[a]}
    # uchylona jest tez kazda jednostka podrzedna wzgledem uchylonej (prefiks adresu)
    martwe = {a for a in istniejace if any(a[:i] in uchylone for i in range(1, len(a) + 1))}

    # "Art. 20. (pominięte)": tekst ujednolicony opuszcza tresc, ktora stoi w ogloszonej ustawie; o jego ustepach nic nie wiemy (#123)
    pominiete = {src(j["id"]) for j in w["jednostki"] if j["rodzaj"] == "art" and POMINIETY_RE.search(j["tekst"])}

    def wg_adresu(wpisy) -> tuple[dict, list]:
        pelne: dict[tuple, dict] = {}  # adres jednostki uznanej za niezgodna -> wpis wyroku
        # wyrok "w zakresie": przepis niezgodny tylko czesciowo, NIE trafia do heldUnits; jeden przepis moze miec kilka takich wyrokow (#126)
        czesciowe: dict[tuple, tuple] = {}
        for hw in wpisy or []:
            ha = adres_z_tekstu(hw["adres"])
            if ha in istniejace and ha not in martwe:
                if hw.get("w_zakresie"):
                    czesciowe.setdefault((ha, hw["wyrok"]), (ha, hw))
                else:
                    pelne.setdefault(ha, hw)
        return pelne, list(czesciowe.values())

    held_adr, zakresowe = wg_adresu(held)
    pom_adr, pom_zakresowe = wg_adresu(held_pominiete)
    # to, co pokazuje czynny wyrok, nie wraca drugi raz jako zdjete regula
    zakresowe = [(a, hw) for a, hw in zakresowe if a not in held_adr]  # wyrok pelny wygrywa nad zakresowym
    czynne = {(a, hw["wyrok"]) for a, hw in [*held_adr.items(), *zakresowe]}
    pom_adr = {a: hw for a, hw in pom_adr.items() if a not in held_adr and (a, hw["wyrok"]) not in czynne}
    pom_zakresowe = [(a, hw) for a, hw in pom_zakresowe if a not in held_adr and (a, hw["wyrok"]) not in czynne]
    zgubione_kreski = bez_kresek(" ".join(teksty.values()))
    przejsciowe = artykuly_przejsciowe(pathlib.Path(html).read_text(encoding="utf-8", errors="replace"))
    dobre, zle, szczegoly = [], [], []
    dobre_szcz: dict[tuple, str] = {}
    martwe_ref, szczegoly_uch = [], []
    for o in w["odeslania"]:
        cel = oznacz([o[k] for k in ("art", "ust", "pkt", "lit")])
        s = src(o["z"])
        if not s:
            continue
        if cel not in istniejace and cel[:1] in pominiete:
            continue
        if o.get("zakres_wewn") and (cel not in istniejace or cel in martwe):
            continue  # srodek zakresu "art. a-b": uchylony/brakujacy czlon to nie usterka, tylko konce zakresu (#44)
        para = (nr(s), nr(cel), o["tekst"])
        if cel in istniejace and cel in martwe:
            wpis = {"przepis": tekst_adresu(s), "odeslanie": o["tekst"], "cel": tekst_adresu(cel),
                    "cytat": wycinek(teksty.get(o["z"], ""), o["tekst"])}
            # przepis koncowy, jednorazowy albo wskazujacy dawne brzmienie: zwykle historia, nie usterka (check_refs.przejsciowy);
            # poza Lean, ale nie ginie: o pokazaniu decyduje ocena pojedyncza (#126)
            if any(KONCOWE_RE.search(teksty.get(x, "")) for x in [o["z"]] + rodzice(o["z"])):
                regula = "przepis końcowy (o wejściu w życie albo utracie mocy)"
            elif przejsciowy(teksty, o["z"]):
                regula = "przepis przejściowy, jednorazowy albo wskazujący dawne brzmienie"
            elif w_rozdziale_przejsciowym(o["z"], przejsciowe):
                regula = "rozdział z przepisami przejściowymi"
            else:
                martwe_ref.append(para)
                szczegoly_uch.append(wpis)
                continue
            if regula_out is not None:
                regula_out.append({**wpis, "rodzaj": "odeslanie_do_uchylonego", "regula": regula})
        elif cel in istniejace:
            dobre.append(para)
            if cel in held_adr or cel in pom_adr:
                dobre_szcz[para] = wycinek(teksty.get(o["z"], ""), o["tekst"])
        elif rozbij_zakres(cel[-1][1], {a[-1][1] for a in istniejace if len(a) == len(cel) and a[:-1] == cel[:-1]
                                        and a[-1][0] == cel[-1][0]}, 2 if zgubione_kreski else 3):
            continue  # "ust. 1113" = "ust. 11–13" bez kreski: oba konce istnieja (#123)
        elif any(r.search(teksty.get(x, "")) for x in [o["z"]] + rodzice(o["z"]) for r in (KONCOWE_RE, PRZEJSCIOWY_SCISLE_RE)):
            continue  # przepis przejsciowy. Sam miniony rok nie wystarcza: blad mogl byc od poczatku (DU/2022/2687 art. 6 ust. 7)
        else:
            zle.append(para)
            szczegoly.append({"przepis": tekst_adresu(s), "odeslanie": o["tekst"], "cel": tekst_adresu(cel),
                              # artykulu nie ma wcale: build_all pyta o niego inne teksty aktu (cel_w_zrodle.py)
                              "brak_artykulu": cel[0][1] if cel[:1] not in istniejace else None,
                              "zgubiony": zgubiony_numer(cel, istniejace),
                              "jednorazowy": przejsciowy(teksty, o["z"]),
                              "cytat": wycinek(teksty.get(o["z"], ""), o["tekst"])})

    import collections
    duble = [a for a, n in collections.Counter(wlasne).items() if n > 1]
    if duble_out is not None:
        duble_out.extend((k, id_adresu[a]) for k, a in enumerate(duble))
    art_nums, powod_luk = numery_artykulow(wlasne, zakresy)
    for lo, hi in luki_wyjasnione(html, luki(art_nums)):
        art_nums.extend(range(lo + 1, hi))  # numery z uchylonego rozdzialu: znane i nieobowiazujace, jak zbiorcze "Art. 3-9. (uchylone)"
    art_nums.sort()
    pary_luk = luki(art_nums)
    if luki_out is not None:
        for lo, hi in pary_luk:
            brak = f"art. {lo + 1}" if hi == lo + 2 else f"art. {lo + 1}-{hi - 1}"
            luki_out.append({"przepis": f"art. {lo}", "brakuje": list(range(lo + 1, hi)), "cytat": f"brak {brak} (po art. {lo} jest art. {hi})"})
    nazwa = eli.replace("/", "_")
    adresy = [None] * len(numery)
    for a, n in numery.items():
        adresy[n] = tekst_adresu(a)
    # kolejnosc jednostek, odesłan i uchylonych jest nieistotna dla znaczenia aktu; zapisujemy je rosnaco
    # po numerze adresu (odeslania po `dst`), zeby jadro sprawdzalo przynaleznosc jednym przebiegiem
    # (`memCheck`/`noneIn` w Basic.lean) zamiast O(odeslania * jednostki)
    held_nry = sorted(numery[a] for a in held_adr)
    held_ref = [p for p in dobre if p[1] in set(held_nry)]
    def dop(hw):
        return {"zrodlo": "mechaniczne", "wyrok": hw["wyrok"], "sygnatura": hw.get("sygnatura"),
                "data_ogloszenia": hw.get("data_ogloszenia"), "utrata_mocy": hw["utrata_mocy"],
                "w_zakresie": hw.get("w_zakresie", False)}
    def wpis_tk(rodzaj, przepis, cytat, hw):
        return {"rodzaj": rodzaj, "przepis": przepis, "cytat": cytat, "dopasowanie": dop(hw)}

    def usterki_tk(pelne, czesciowe) -> list[dict]:
        wynik = [wpis_tk("uznany_niezgodny", tekst_adresu(a), f"wyrok TK {hw.get('sygnatura') or hw['wyrok']}: {hw.get('cytat', '')}", hw)
                 for a, hw in pelne.items()]
        po_numerze = {numery[a]: hw for a, hw in pelne.items()}
        wynik += [wpis_tk("odeslanie_do_niezgodnego", adresy[p[0]], dobre_szcz[p], po_numerze[p[1]])
                  for p in dobre if p[1] in po_numerze]
        # bez Lean: mechaniczne dopasowanie sentencji, rodzina nieaktualne
        wynik += [wpis_tk("niezgodny_w_zakresie", tekst_adresu(a),
                          f"wyrok TK {hw.get('sygnatura') or hw['wyrok']} (w zakresie): {hw.get('cytat', '')}", hw)
                  for a, hw in czesciowe]
        return wynik

    if held_out is not None:
        held_out.extend(usterki_tk(held_adr, zakresowe))
    if regula_out is not None:
        for adr, hw in pom_adr.items():
            regula_out.extend({**u, "regula": hw["pominiety"]} for u in usterki_tk({adr: hw}, []))
        for adr, hw in pom_zakresowe:
            regula_out.extend({**u, "regula": hw["pominiety"]} for u in usterki_tk({}, [(adr, hw)]))
    units = [f"⟨{numery[a]}, .{a[-1][0]}⟩" for a in sorted(istniejace, key=numery.__getitem__)]
    dobre.sort(key=lambda p: p[1])
    zle.sort(key=lambda p: p[1])
    martwe_ref.sort(key=lambda p: p[1])

    l = [
        "import PlLaw.Basic", "", "set_option maxRecDepth 1000000",
        "",
        f"/-! {eli}: {bezpieczny_komentarz(title)} (wygenerowane przez tools/gen_lean.py, nie edytuj) -/",
        "",
        f"namespace PlLaw.Acts.{nazwa}",
        "open PlLaw",
        "",
        "def act : Act where",
        f"  eli := {lean_str(eli)}",
        f"  title := {lean_str(title)}",
        "  addrs := #[" + ", ".join(lean_str(x) for x in adresy) + "]",
        "  units := [" + ", ".join(units) + "]",
        "  refs := [" + ", ".join(f"⟨{s}, {d}⟩" for s, d, _ in dobre) + "]",
        "  repealed := [" + ", ".join(str(n) for n in sorted(numery[a] for a in martwe)) + "]",
        "  artNums := [" + ", ".join(map(str, art_nums)) + "]",
        "  gaps := [" + ", ".join(f"({lo}, {hi})" for lo, hi in pary_luk) + "]",
        *(["  held := [" + ", ".join(map(str, held_nry)) + "]"] if held_nry else []),
        "",
        "/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/",
        "theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)",
        "",
        "/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/",
        "theorem refs_live_except_faults : act.refsLive :=\n  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)",
        "",
        "/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/",
        "def own : List Nat := [" + ", ".join(str(numery[a]) for a in wlasne) + "]",
        "",
        *(["/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/",
           "theorem own_nodup : strictInc own = true := by decide +kernel"] if not duble else []),
        # dla kazdego dubla: dwie rozne pozycje w tekscie z tym samym adresem
        *[f"/-- dubel: {bezpieczny_komentarz(tekst_adresu(a))} -/\ntheorem dup_{k} : own[{i}]! = own[{j}]! := by decide +kernel"
          for k, (a, i, j) in enumerate(
              (a, wlasne.index(a), wlasne.index(a, wlasne.index(a) + 1)) for a in duble)],
        "",
        "/-- Odesłania do jednostek, których w akcie nie ma. -/",
        "def faults : List Ref := [" + ", ".join(f"⟨{s}, {d}⟩" for s, d, _ in zle) + "]",
    ]
    for s, d, t in zle:
        l.append(f"-- usterka: {bezpieczny_komentarz(adresy[s])} -> {bezpieczny_komentarz(t)}")
    l += [
        "",
        "theorem faults_broken : ∀ r ∈ faults, act.broken r :=\n  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)",
        "",
        "/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/",
        "def deadFaults : List Ref := [" + ", ".join(f"⟨{s}, {d}⟩" for s, d, _ in martwe_ref) + "]",
        *[f"-- uchylone: {bezpieczny_komentarz(adresy[s])} -> {bezpieczny_komentarz(t)}" for s, d, t in martwe_ref],
        "",
        "theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=\n  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)",
        "",
        f"/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą, numery z uchylonych rozdziałów wchodzą){'; ' + powod_luk if powod_luk else ''}. -/",
        "theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel",
        "",
        "/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/",
        "theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel",
        "",
        "/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/",
        "theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=\n  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def",
        *[f"-- luka: art. {lo} -> art. {hi}" for lo, hi in pary_luk],
        "",
        *sound_or_faults(wlasne, duble, bool(zle), bool(martwe_ref), bool(pary_luk)),
        *(["",
           "/-- Jednostki uznane przez TK za niezgodne z Konstytucją (nadal w tekście, nieuchylone). -/",
           "def heldUnits : List Nat := [" + ", ".join(map(str, held_nry)) + "]",
           "",
           "/-- Odesłania do takich jednostek. -/",
           "def heldRefs : List Ref := [" + ", ".join(f"⟨{s}, {d}⟩" for s, d, _ in held_ref) + "]",
           *[f"-- wyrok TK: {bezpieczny_komentarz(adresy[numery[h]])} ({bezpieczny_komentarz(str(held_adr[h].get('sygnatura') or held_adr[h]['wyrok']))})"
             for h in sorted(held_adr, key=numery.__getitem__)],
           "",
           *held_twierdzenie()] if held_nry else []),
        "",
        f"end PlLaw.Acts.{nazwa}",
        "",
    ]
    return "\n".join(l), len(dobre), len(zle), szczegoly, szczegoly_uch


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("html")
    ap.add_argument("--eli", required=True)
    ap.add_argument("--title", default="")
    a = ap.parse_args()
    import os
    import wyroki_tk
    held = wyroki_tk.wczytaj_held(pathlib.Path(os.environ.get("LEAN_PL_LAW_DATA") or ROOT / "data")).get(a.eli)
    kod, ok, zle, _, _ = generuj_pelny(a.html, a.eli, a.title, held=held)
    cel = ROOT / "PlLaw" / "Acts" / (a.eli.replace("/", "_") + ".lean")
    cel.parent.mkdir(parents=True, exist_ok=True)
    cel.write_text(kod, encoding="utf-8")
    print(cel.name, "odeslania poprawne:", ok, "usterki:", zle)


if __name__ == "__main__":
    main()
