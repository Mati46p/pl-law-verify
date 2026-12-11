"""Benchmark draftu DFlash2 (none/q8/bf16) na 30 fragmentach OCR z 1997_483.

Uzycie: python tools/ocr_korekta/bench_draft.py [--tryby none,q8,bf16] [--wynik results/ocr_draft_bench.json]
Dla kazdego trybu uruchamia serwer.ps1, czeka na /health, wysyla 30 promptow
(temperatura 0, max 256 tokenow), mierzy tok/s, akceptacje draftu i VRAM, zatrzymuje serwer.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import subprocess
import sys
import time
import urllib.request
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import llm  # noqa: E402

KORZEN = Path(__file__).resolve().parents[2]
PDF = Path(os.environ.get("OCR_BENCH_PDF", r"C:\Users\mati0\pl-law-verify\data\pdf\1997_483"))
SERWER = Path(__file__).with_name("serwer.ps1")
N_PROMPTOW = 30
MAX_ZNAKOW = 450


def fragmenty() -> list[str]:
    """Deterministyczne fragmenty (~450 znakow, cale linie) rownomiernie z calego aktu."""
    pliki = sorted(PDF.glob("p-*.txt"), key=lambda p: int(p.stem.split("-")[1]))
    wszystkie: list[str] = []
    for p in pliki:
        bufor = ""
        for linia in p.read_text(encoding="utf-8").splitlines():
            if len(bufor) + len(linia) > MAX_ZNAKOW and bufor:
                wszystkie.append(bufor.strip())
                bufor = ""
            bufor += linia + "\n"
        if len(bufor.strip()) > 200:
            wszystkie.append(bufor.strip())
    wszystkie = [f for f in wszystkie if len(f) > 200]
    krok = len(wszystkie) / N_PROMPTOW
    return [wszystkie[int(i * krok)] for i in range(N_PROMPTOW)]


def prompt(fragment: str) -> str:
    return f"{llm.INSTRUKCJA}\n\n{fragment}"


def vram_mib() -> int:
    out = subprocess.run(["nvidia-smi", "--query-gpu=memory.used", "--format=csv,noheader,nounits"],
                         capture_output=True, text=True).stdout
    return int(out.strip().splitlines()[0])


def czekaj_zdrowie(url: str, limit: float = 900) -> None:
    t0 = time.time()
    while time.time() - t0 < limit:
        try:
            with urllib.request.urlopen(url + "/health", timeout=3) as r:
                if r.status == 200:
                    return
        except Exception:
            time.sleep(2)
    raise RuntimeError("serwer nie wstal w limicie czasu")


def pomiar(model: str, tryb: str, prompty: list[str], logi: Path) -> dict:
    vram_przed = vram_mib()
    log = open(logi / f"serwer_{model}_{tryb}.log", "w", encoding="utf-8")
    proc = subprocess.Popen(
        ["powershell", "-NoProfile", "-File", str(SERWER), "-Model", model, "-Draft", tryb],
        stdout=log, stderr=subprocess.STDOUT)
    try:
        czekaj_zdrowie(llm.ADRES)
        llm.popraw("Popraw tylko błędy OCR, zwróć tekst.\n\nAla ma kota.", max_tokens=16)  # rozgrzewka
        wyniki, tps, ms, tok, dn, da = [], [], 0.0, 0, 0, 0
        for p in prompty:
            d = llm.popraw(prompt(p), pelna_odpowiedz=True)
            wyniki.append(d["choices"][0]["message"]["content"])
            t = d.get("timings", {})
            tps.append(t.get("predicted_per_second", 0))
            ms += t.get("predicted_ms", 0)
            tok += t.get("predicted_n", 0)
            dn += t.get("draft_n", 0)
            da += t.get("draft_n_accepted", 0)
        vram = vram_mib()
    finally:
        subprocess.run(["taskkill", "/F", "/T", "/PID", str(proc.pid)], capture_output=True)
        log.close()
        time.sleep(3)
    return {
        "model": model,
        "tryb": tryb,
        "tok_na_s": round(tok / (ms / 1000), 2) if ms else None,
        "tok_na_s_mediana": sorted(tps)[len(tps) // 2],
        "tokeny": tok,
        "draft_n": dn,
        "draft_zaakceptowane": da,
        "akceptacja": round(da / dn, 4) if dn else None,
        "vram_mib_razem": vram,
        "vram_mib_przyrost": vram - vram_przed,
        "sha256_wyjsc": hashlib.sha256("\x00".join(wyniki).encode()).hexdigest(),
        "wyjscia": wyniki,
    }


def zapisz(sciezka: Path, model: str, wyniki: list[dict], prompty: list[str]) -> None:
    """Scala wyniki z istniejacym plikiem (model -> tryb -> wynik) i odtwarza JSONL odpowiedzi."""
    dane = {}
    if sciezka.exists():
        dane = json.loads(sciezka.read_text(encoding="utf-8"))
    dane.update({"prompty": len(prompty), "max_tokens": 256, "temperatura": 0})
    wm = dane.setdefault("modele", {}).setdefault(model, {})
    for w in wyniki:
        wm[w["tryb"]] = w
    baza = wm.get("none", {}).get("wyjscia")
    for w in wm.values():
        if baza and w.get("wyjscia"):
            w["identyczne_z_none"] = w["wyjscia"] == baza
            w["rozne_prompty"] = sum(x != y for x, y in zip(w["wyjscia"], baza))
    sciezka.parent.mkdir(parents=True, exist_ok=True)
    sciezka.write_text(json.dumps(dane, ensure_ascii=False, indent=1), encoding="utf-8")
    with open(sciezka.with_name("ocr_llm_odpowiedzi.jsonl"), "w", encoding="utf-8") as f:
        for m, tryby in dane["modele"].items():
            for tryb, w in tryby.items():
                for i, (p, o) in enumerate(zip(prompty, w.get("wyjscia", []))):
                    f.write(json.dumps({"model": m, "tryb": tryb, "idx": i,
                                        "prompt": prompt(p), "odpowiedz": o}, ensure_ascii=False) + chr(10))


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--model", default="bielik", choices=["bielik", "pllum-iq2", "pllum-iq3"])
    ap.add_argument("--tryby", default=None, help="domyslnie none,q8,bf16 dla bielik, none dla PLLuM")
    ap.add_argument("--wynik", default=str(KORZEN / "results" / "ocr_draft_bench.json"))
    ap.add_argument("--logi", default=os.environ.get("TEMP", "."))
    a = ap.parse_args()
    tryby = (a.tryby or ("none,q8,bf16" if a.model == "bielik" else "none")).split(",")
    prompty = fragmenty()
    for t in tryby:
        try:
            w = pomiar(a.model, t, prompty, Path(a.logi))
        except Exception as e:  # serwer padl / nie wstal: zapisz blad i jedz dalej
            subprocess.run(["taskkill", "/F", "/IM", "llama-server.exe"], capture_output=True)
            w = {"model": a.model, "tryb": t, "blad": repr(e)}
        zapisz(Path(a.wynik), a.model, [w], prompty)  # zapis po kazdym trybie
        print({k: v for k, v in w.items() if k != "wyjscia"}, flush=True)


if __name__ == "__main__":
    main()
