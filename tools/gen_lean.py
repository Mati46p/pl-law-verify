"""HTML aktu -> plik Lean z jednostkami, odeslaniami i twierdzeniami sprawdzanymi przez jadro.

Uzycie: python tools/gen_lean.py data/html/2024_1061.html --eli DU/2024/1061 [--title "..."]
Wynik: PlLaw/Acts/DU_RRRR_POZ.lean
  - `act`: odeslania poprawne + twierdzenie `refs_valid` (kazde wskazuje istniejaca jednostke),
  - `faults`: odeslania do nieistniejacych jednostek + twierdzenie `faults_broken`.
"""
import argparse
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from check_refs import adres, norm  # noqa: E402
from parse_act import parsuj  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parent.parent
POZIOMY = ("art.", "ust.", "pkt", "lit.")
KIND = {1: "art", 2: "ust", 3: "pkt", 4: "lit"}


def tekst_adresu(a: tuple) -> str:
    return " ".join(f"{p} {n}" for p, n in zip(POZIOMY, a))


def lean_str(s: str) -> str:
    return json.dumps(s, ensure_ascii=False)


def generuj(html: str, eli: str, title: str) -> tuple[str, int, int]:
    w = parsuj(html)
    numery: dict[tuple, int] = {}

    def nr(a: tuple) -> int:
        return numery.setdefault(a, len(numery))

    istniejace = set()
    for j in w["jednostki"]:
        a = tuple(norm(x) for x in adres(j["id"]) if x is not None)
        for i in range(1, len(a) + 1):
            istniejace.add(a[:i])
    for a in sorted(istniejace):
        nr(a)

    def src(jid: str) -> tuple:
        return tuple(norm(x) for x in adres(jid) if x is not None)

    dobre, zle = [], []
    for o in w["odeslania"]:
        cel = tuple(x for x in (norm(o[k]) for k in ("art", "ust", "pkt", "lit")) if x is not None)
        s = src(o["z"])
        if not s:
            continue
        para = (nr(s), nr(cel), o["tekst"])
        (dobre if cel in istniejace else zle).append(para)

    nazwa = eli.replace("/", "_")
    adresy = [None] * len(numery)
    for a, n in numery.items():
        adresy[n] = tekst_adresu(a)
    units = [f"⟨{numery[a]}, .{KIND[len(a)]}⟩" for a in sorted(istniejace)]

    l = [
        "import PlLaw.Basic", "", "set_option maxRecDepth 1000000",
        "",
        f"/-! {eli}: {title} (wygenerowane przez tools/gen_lean.py, nie edytuj) -/",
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
        "",
        "/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/",
        "theorem refs_valid : act.refsValid := by decide +kernel",
        "",
        "/-- Odesłania do jednostek, których w akcie nie ma. -/",
        "def faults : List Ref := [" + ", ".join(f"⟨{s}, {d}⟩" for s, d, _ in zle) + "]",
    ]
    for s, d, t in zle:
        l.append(f"-- usterka: {adresy[s]} -> {t!r}")
    l += [
        "",
        "theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel",
        "",
        f"end PlLaw.Acts.{nazwa}",
        "",
    ]
    return "\n".join(l), len(dobre), len(zle)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("html")
    ap.add_argument("--eli", required=True)
    ap.add_argument("--title", default="")
    a = ap.parse_args()
    kod, ok, zle = generuj(a.html, a.eli, a.title)
    cel = ROOT / "PlLaw" / "Acts" / (a.eli.replace("/", "_") + ".lean")
    cel.parent.mkdir(parents=True, exist_ok=True)
    cel.write_text(kod, encoding="utf-8")
    print(cel.name, "odeslania poprawne:", ok, "usterki:", zle)


if __name__ == "__main__":
    main()
