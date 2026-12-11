"""Porownuje pobrane zbiory orzeczen HF z lista plikow repo na HF: brak pliku albo inny rozmiar (Refs #45).

Uzycie: python tools/sprawdz_hf_orzeczenia.py [--dane KATALOG]   (LEAN_PL_LAW_DATA albo <repo>/data)
Kod wyjscia 0 = komplet, 1 = braki lub rozmiary sie nie zgadzaja.
"""
import argparse
import fnmatch
import os
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from fetch_hf_orzeczenia import ZBIORY  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parent.parent


def zdalne(repo, wzorce, api):
    """Slownik sciezka -> rozmiar dla plikow repo objetych wzorcami (None = calosc)."""
    out = {}
    for it in api.list_repo_tree(repo, repo_type="dataset", recursive=True):
        if not hasattr(it, "size") or it.size is None:
            continue  # katalog
        if wzorce is None or any(fnmatch.fnmatch(it.path, w) for w in wzorce):
            out[it.path] = it.size
    return out


def porownaj(zdalnie, katalog):
    """Zwraca (braki, rozne_rozmiary) dla zdalnych plikow wzgledem katalogu lokalnego."""
    braki, rozne = [], []
    for sciezka, rozmiar in sorted(zdalnie.items()):
        f = katalog / sciezka
        if not f.is_file():
            braki.append(sciezka)
        elif f.stat().st_size != rozmiar:
            rozne.append((sciezka, f.stat().st_size, rozmiar))
    return braki, rozne


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--dane", default=os.environ.get("LEAN_PL_LAW_DATA") or str(ROOT / "data"))
    a = ap.parse_args(argv)
    from huggingface_hub import HfApi

    api = HfApi()
    zle = 0
    for repo, wzorce in ZBIORY.items():
        katalog = pathlib.Path(a.dane) / "hf_orzeczenia" / repo.replace("/", "__")
        zd = zdalne(repo, wzorce, api)
        braki, rozne = porownaj(zd, katalog)
        gb = sum(zd.values()) / 1e9
        print(f"{repo}: plikow zdalnych {len(zd)} ({gb:.2f} GB), brakuje {len(braki)}, rozny rozmiar {len(rozne)}")
        for b in braki:
            print("  BRAK", b)
        for s, lok, zdal in rozne:
            print(f"  ROZMIAR {s}: lokalnie {lok}, na HF {zdal}")
        zle += len(braki) + len(rozne)
    print("OK: komplet" if not zle else f"UWAGA: {zle} problemow")
    return 1 if zle else 0


if __name__ == "__main__":
    sys.exit(main())
