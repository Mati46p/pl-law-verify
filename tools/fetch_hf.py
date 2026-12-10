"""Pobiera zbiory Dziennika Ustaw z Hugging Face (PolskiAgentW, CC0) do data/hf.

build_all.py bierze z nich drzewa struktury dla aktow, ktore Sejm udostepnia tylko w PDF.
Pomija pliki juz pobrane z poprawnym rozmiarem.
"""
import json
import sys
import urllib.request
from pathlib import Path

DATA = Path(__file__).resolve().parent.parent / "data" / "hf"
ZBIORY = [
    "dziennik-ustaw-md",
    "dziennik-ustaw-2000-2011-md",
    "dziennik-ustaw-1990-1999-md",
    "dziennik-ustaw-1918-1989-md",
]


def main() -> int:
    DATA.mkdir(parents=True, exist_ok=True)
    for zbior in ZBIORY:
        api = f"https://huggingface.co/api/datasets/PolskiAgentW/{zbior}/tree/main/data"
        with urllib.request.urlopen(api) as r:
            pliki = [f for f in json.load(r) if f["path"].endswith(".parquet")]
        for f in pliki:
            cel = DATA / Path(f["path"]).name
            if cel.exists() and cel.stat().st_size == f["size"]:
                print(f"{cel.name}: jest")
                continue
            url = f"https://huggingface.co/datasets/PolskiAgentW/{zbior}/resolve/main/{f['path']}"
            tmp = cel.with_suffix(".part")
            urllib.request.urlretrieve(url, tmp)
            if tmp.stat().st_size != f["size"]:
                print(f"{cel.name}: zly rozmiar", file=sys.stderr)
                return 1
            tmp.replace(cel)
            print(f"{cel.name}: pobrany ({f['size']} B)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
