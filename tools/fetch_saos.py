"""Pobieranie calej bazy orzeczen SAOS przez API hurtowe (dump). Refs #45.

Wynik: data/saos/judgments/page_NNNNNN.jsonl.gz (jedno orzeczenie na linie),
data/saos/state.json (nastepna strona do pobrania), data/saos/failed.json (bledy),
data/saos/commonCourts.json, scChambers.json (slowniki, raz).
Przerwany przebieg wznawia sie od state.json.
"""
import gzip
import json
import sys
import time
import urllib.request
from pathlib import Path

BASE = "https://www.saos.org.pl/api/dump"
OUT = Path(__file__).resolve().parent.parent / "data" / "saos"
PAGES = OUT / "judgments"
STATE = OUT / "state.json"
FAILED = OUT / "failed.json"
PAGE_SIZE = 100
DELAY = 1.0
UA = "pl-law-verify/0.1"


def get(url, tries=6):
    for i in range(tries):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": UA, "Accept": "application/json"})
            with urllib.request.urlopen(req, timeout=120) as r:
                return json.loads(r.read().decode("utf-8"))
        except Exception as e:
            wait = min(2 ** i * 5, 300)
            print(f"blad {url}: {e}; ponowie za {wait}s", flush=True)
            time.sleep(wait)
    return None


def load(p, default):
    try:
        return json.loads(p.read_text(encoding="utf-8"))
    except Exception:
        return default


def save(p, obj):
    tmp = p.with_suffix(".tmp")
    tmp.write_text(json.dumps(obj, ensure_ascii=False), encoding="utf-8")
    tmp.replace(p)


def dictionaries():
    for name in ("commonCourts", "scChambers"):
        f = OUT / f"{name}.json"
        if f.exists():
            continue
        items, n = [], 0
        while True:
            d = get(f"{BASE}/{name}?pageSize={PAGE_SIZE}&pageNumber={n}")
            if d is None:
                break
            items += d["items"]
            if not any(l["rel"] == "next" for l in d["links"]):
                save(f, items)
                break
            n += 1
            time.sleep(DELAY)


def main():
    PAGES.mkdir(parents=True, exist_ok=True)
    max_pages = int(sys.argv[1]) if len(sys.argv) > 1 else None
    dictionaries()
    state = load(STATE, {"next_page": 0})
    failed = load(FAILED, {})
    page, done = state["next_page"], 0
    while max_pages is None or done < max_pages:
        d = get(f"{BASE}/judgments?pageSize={PAGE_SIZE}&pageNumber={page}")
        if d is None:
            failed[str(page)] = time.strftime("%Y-%m-%d %H:%M:%S")
            save(FAILED, failed)
            page += 1
            save(STATE, {"next_page": page})
            continue
        if not d["items"]:
            print(f"koniec na stronie {page}", flush=True)
            break
        f = PAGES / f"page_{page:06d}.jsonl.gz"
        tmp = f.with_suffix(".tmp")
        with gzip.open(tmp, "wt", encoding="utf-8") as g:
            for it in d["items"]:
                g.write(json.dumps(it, ensure_ascii=False) + "\n")
        tmp.replace(f)
        failed.pop(str(page), None)
        page += 1
        done += 1
        save(STATE, {"next_page": page})
        if page % 20 == 0:
            print(f"strona {page}", flush=True)
        if not any(l["rel"] == "next" for l in d["links"]):
            print(f"koniec po stronie {page - 1}", flush=True)
            break
        time.sleep(DELAY)


if __name__ == "__main__":
    main()
