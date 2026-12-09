"""Migawka danych: pack -> dist/snapshot-RRRR-MM-DD.zip, unpack <zip|URL> -> data/.

Uzycie:
  python tools/snapshot.py pack [--data KATALOG] [--out PLIK.zip]
  python tools/snapshot.py unpack <zip lub URL> [--data KATALOG]
Zawartosc: html/*, lists/*, manifest.json (sha256 kazdego pliku, liczba aktow, data).
Katalog danych: --data, zmienna LEAN_PL_LAW_DATA, domyslnie <repo>/data. Tylko stdlib.
Zip jest deterministyczny (stale znaczniki czasu, posortowane wpisy).
"""
import argparse
import datetime
import hashlib
import json
import os
import pathlib
import shutil
import sys
import tempfile
import urllib.request
import zipfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
PODKATALOGI = ("html", "lists")
STALA_DATA = (2020, 1, 1, 0, 0, 0)


def katalog(jawny):
    return pathlib.Path(jawny or os.environ.get("LEAN_PL_LAW_DATA") or ROOT / "data")


def sha256(sciezka):
    h = hashlib.sha256()
    with open(sciezka, "rb") as f:
        for blok in iter(lambda: f.read(1 << 20), b""):
            h.update(blok)
    return h.hexdigest()


def pack(a):
    dane = katalog(a.data)
    pliki = sorted(p for sub in PODKATALOGI if (dane / sub).is_dir()
                   for p in (dane / sub).rglob("*") if p.is_file())
    if not pliki:
        sys.exit(f"Brak plikow w {dane}/html ani {dane}/lists")
    pliki_rel = [p.relative_to(dane).as_posix() for p in pliki]
    dzis = datetime.date.today().isoformat()
    manifest = {
        "data": dzis,
        "liczba_aktow": sum(1 for r in pliki_rel if r.startswith("html/") and r.endswith(".html")),
        "liczba_plikow": len(pliki_rel),
        "sha256": {r: sha256(dane / r) for r in pliki_rel},
    }
    out = pathlib.Path(a.out) if a.out else ROOT / "dist" / f"snapshot-{dzis}.zip"
    out.parent.mkdir(parents=True, exist_ok=True)

    def wpis(zf, nazwa, bajty):
        zi = zipfile.ZipInfo(nazwa, STALA_DATA)
        zi.compress_type = zipfile.ZIP_DEFLATED
        zi.external_attr = 0o644 << 16
        zf.writestr(zi, bajty)

    with zipfile.ZipFile(out, "w") as zf:
        wpis(zf, "manifest.json", (json.dumps(manifest, indent=1, sort_keys=True) + "\n").encode("utf-8"))
        for r in pliki_rel:
            wpis(zf, r, (dane / r).read_bytes())
    print(f"migawka: {out} ({manifest['liczba_aktow']} aktow, {len(pliki_rel)} plikow, "
          f"{out.stat().st_size // 1024} KiB)")


def unpack(a):
    zrodlo = a.zrodlo
    tmp = None
    if zrodlo.startswith(("http://", "https://")):
        tmp = tempfile.NamedTemporaryFile(suffix=".zip", delete=False)
        tmp.close()
        print(f"pobieranie {zrodlo}")
        req = urllib.request.Request(zrodlo, headers={"User-Agent": "pl-law-verify-snapshot"})
        with urllib.request.urlopen(req, timeout=120) as r, open(tmp.name, "wb") as f:
            shutil.copyfileobj(r, f)
        zrodlo = tmp.name
    try:
        dane = katalog(a.data)
        with zipfile.ZipFile(zrodlo) as zf:
            try:
                manifest = json.loads(zf.read("manifest.json"))
            except KeyError:
                sys.exit("Migawka bez manifest.json")
            oczekiwane = manifest["sha256"]
            nazwy = set(zf.namelist()) - {"manifest.json"}
            if nazwy != set(oczekiwane):
                sys.exit(f"Zawartosc zipa nie zgadza sie z manifestem (roznica: {sorted(nazwy ^ set(oczekiwane))[:5]})")
            # weryfikacja przed zapisem czegokolwiek
            for r, suma in oczekiwane.items():
                if r.startswith("/") or ".." in r.split("/"):
                    sys.exit(f"Niedozwolona sciezka w migawce: {r}")
                if hashlib.sha256(zf.read(r)).hexdigest() != suma:
                    sys.exit(f"Zla suma sha256: {r}")
            for r in sorted(oczekiwane):
                cel = dane / r
                cel.parent.mkdir(parents=True, exist_ok=True)
                cel.write_bytes(zf.read(r))
        (dane / "snapshot.json").write_text(
            json.dumps({"data": manifest["data"], "liczba_aktow": manifest["liczba_aktow"]}, indent=1) + "\n",
            encoding="utf-8", newline="\n")
        print(f"rozpakowano {len(oczekiwane)} plikow do {dane} (migawka {manifest['data']}, "
              f"{manifest['liczba_aktow']} aktow, sha256 OK)")
    finally:
        if tmp:
            os.unlink(tmp.name)


def info(a):
    """JSON do meta.json: data migawki i liczba aktow (w trybie --samples: tylko samples/)."""
    if a.samples:
        n = len(list((ROOT / "samples").glob("*.html")))
        wynik = {"migawka": "samples", "liczba_aktow": n}
    else:
        dane = katalog(a.data)
        n = len(list((dane / "html").glob("*.html"))) if (dane / "html").is_dir() else 0
        data = "nieznana"
        f = dane / "snapshot.json"
        if f.is_file():
            data = json.loads(f.read_text(encoding="utf-8")).get("data", data)
        wynik = {"migawka": data, "liczba_aktow": n}
    print(json.dumps(wynik))


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sp = ap.add_subparsers(dest="cmd", required=True)
    p = sp.add_parser("pack")
    p.add_argument("--data")
    p.add_argument("--out")
    p.set_defaults(f=pack)
    u = sp.add_parser("unpack")
    u.add_argument("zrodlo")
    u.add_argument("--data")
    u.set_defaults(f=unpack)
    i = sp.add_parser("info")
    i.add_argument("--data")
    i.add_argument("--samples", action="store_true")
    i.set_defaults(f=info)
    a = ap.parse_args()
    a.f(a)


if __name__ == "__main__":
    main()
