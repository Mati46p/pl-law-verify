"""data/norms/probka_50.md: 50 losowych norm (seed 50) do recznej akceptacji przez wlasciciela (Refs #11)."""
import json
import os
import random

KORZEN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def kom(s: str) -> str:
    return s.replace("|", "\\|").replace("\n", " ")


def tabela(normy: list[dict], n: int = 50, seed: int = 50) -> str:
    wyb = sorted(random.Random(seed).sample(normy, min(n, len(normy))), key=lambda x: normy.index(x))
    L = ["# Próbka 50 norm KC art. 535–602 do akceptacji", "",
         f"Losowanie: seed {seed}, {len(wyb)} z {len(normy)} norm. Do każdego wiersza: OK / popraw (co).", "",
         "| id | przepis | cytat | typowanie | akceptacja |", "|---|---|---|---|---|"]
    for x in wyb:
        typ = (f"podmiot: {x['podmiot']}; modalność: {x['modalnosc']}; czynność: {x['czynnosc']}; "
               f"warunki: {', '.join(x['warunki']) or '–'}; wyjątek od: {', '.join(x['wyjatki_od']) or '–'}; pewność: {x['pewnosc']}")
        if x["uwagi"]:
            typ += f"; uwagi: {x['uwagi']}"
        L.append(f"| {x['id']} | {kom(x['przepis'])} | {kom(x['cytat'])} | {kom(typ)} |  |")
    return "\n".join(L) + "\n"


def main() -> None:
    normy = json.load(open(os.path.join(KORZEN, "data", "norms", "kc_535_602.json"), encoding="utf-8"))
    with open(os.path.join(KORZEN, "data", "norms", "probka_50.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write(tabela(normy))


if __name__ == "__main__":
    main()
