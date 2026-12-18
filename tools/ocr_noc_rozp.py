"""Nocny OCR skanow rozporzadzen (Refs #107). Kolejka: results/kolejka_ocr_rozp.json (tools/kolejka_ocr_rozp.py).

Uzycie: python tools/ocr_noc_rozp.py [--sucho] [--do HH:MM]
  --sucho  tylko pokazuje blokade i kolejke, nic nie uruchamia.
Proces dziala z priorytetem Idle. Nie startuje, gdy dziala lake/lean albo przeliczenie
(symetrycznie do noc_przeliczenie.ps1, ktore nie startuje przy OCR). Zapis tylko do data/ocr_uklad.
"""
import argparse
import datetime
import json
import os
import pathlib
import re
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
PADDLE = r"C:\models\venv-paddle\Scripts\python.exe"
IDLE = 0x00000040
KOLIDUJACE = re.compile(r"lake(\.exe)?\s+build|\blean(\.exe)?\b|noc_przeliczenie|tools[\\/](build_all|pokrycie_6129|"
                        r"bramka_danych|tekst_aktualny|gen_ext_lean)\.py", re.I)
PACZKA = 10
ZAPYTANIE = 'Get-CimInstance Win32_Process | ForEach-Object { "$($_.ProcessId)`t$($_.CommandLine)" }'


def procesy() -> list:
    out = subprocess.run(["powershell", "-NoProfile", "-Command", ZAPYTANIE], capture_output=True, text=True,
                         encoding="utf-8", errors="replace").stdout
    res = []
    for w in out.splitlines():
        p, _, cmd = w.partition("\t")
        if p.isdigit() and int(p) != os.getpid():
            res.append((int(p), cmd))
    return res


def kolidujace(lista=None) -> list:
    return [p for p, c in (procesy() if lista is None else lista) if c and KOLIDUJACE.search(c)]


def ustaw_idle() -> None:
    if sys.platform == "win32":
        import ctypes
        k = ctypes.windll.kernel32
        k.SetPriorityClass(k.GetCurrentProcess(), IDLE)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--sucho", action="store_true")
    ap.add_argument("--do", default="08:30")
    a = ap.parse_args()
    kol = json.loads((ROOT / "results" / "kolejka_ocr_rozp.json").read_text(encoding="utf-8"))["skany_do_ocr"]
    zajete = kolidujace()
    print("kolejka:", len(kol), "blokada:", zajete or "brak")
    if zajete:
        print("STOP: dziala lake/lean albo przeliczenie", file=sys.stderr)
        return 3
    if a.sucho:
        return 0
    ustaw_idle()
    h, m = map(int, a.do.split(":"))
    koniec = datetime.datetime.now().replace(hour=h, minute=m, second=0, microsecond=0)
    if koniec < datetime.datetime.now():
        koniec += datetime.timedelta(days=1)
    akty = [x["akt"] for x in kol]
    for i in range(0, len(akty), PACZKA):
        if datetime.datetime.now() >= koniec or kolidujace():
            break
        p = subprocess.run([PADDLE, "-m", "tools.ocr_korekta.ocr_uklad", "ocr", "--akty", ",".join(akty[i:i + PACZKA]),
                            "--zrodlo", "data/pdf_rozp"], cwd=ROOT, creationflags=IDLE if sys.platform == "win32" else 0)
        print("paczka", i, "rc", p.returncode, flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())
