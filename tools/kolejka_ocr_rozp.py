"""Kolejka OCR rozporzadzen (Refs #107). Tylko odczyt danych; zapis wylacznie results/kolejka_ocr_rozp.json.

Wypisuje: skany do OCR (PDF bez HTML, tekst < 400 znakow/strone na pierwszych 3 stronach, bez kompletu
stron w data/ocr_uklad) i akty bez jakiegokolwiek tekstu. Katalog danych: PLV_DATA, inaczej ROOT/data,
inaczej data glownego repo.
"""
import json
import os
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
GLOWNE = pathlib.Path(r"C:\Users\mati0\pl-law-verify")
PROG_ZNAKOW = 400


def dane() -> pathlib.Path:
    if os.environ.get("PLV_DATA"):
        return pathlib.Path(os.environ["PLV_DATA"])
    return ROOT / "data" if (ROOT / "data" / "eli_wszystko_inforce.json").exists() else GLOWNE / "data"


def klucz(a: dict) -> str:
    return f"{a['year']}_{a['pos']}"


def triaz(pdf: pathlib.Path) -> dict:
    from pypdf import PdfReader
    try:
        r = PdfReader(str(pdf))
        n = len(r.pages)
        t = "".join((r.pages[i].extract_text() or "") for i in range(min(n, 3)))
        return {"str": n, "tekst": len(t.strip()) / max(1, min(n, 3)) >= PROG_ZNAKOW}
    except Exception as e:  # noqa: BLE001
        return {"blad": str(e)[:80]}


def ocr_gotowy(d: pathlib.Path, k: str, n: int) -> bool:
    return len(list((d / "ocr_uklad" / k).glob("p-*.json"))) >= n


def kolejka(d: pathlib.Path, cache: dict | None = None) -> dict:
    lista = json.loads((d / "eli_wszystko_inforce.json").read_text(encoding="utf-8"))["DU"]
    rozp = [a for a in lista if a.get("type") == "Rozporządzenie"]
    cache = cache if cache is not None else {}
    skany, bez_tekstu, bledy, zrobione = [], [], [], 0
    for a in rozp:
        k = klucz(a)
        if (d / "html_rozp" / f"{k}.html").exists():
            continue
        pdf = d / "pdf_rozp" / f"{k}.pdf"
        if not pdf.exists():
            bez_tekstu.append(k)
            continue
        t = cache.get(k) or triaz(pdf)
        if "blad" in t:
            bledy.append(k)
        elif not t["tekst"]:
            if ocr_gotowy(d, k, t["str"]):
                zrobione += 1
            else:
                skany.append({"akt": k, "strony": t["str"]})
    return {"rozporzadzen": len(rozp), "skany_do_ocr": skany, "ocr_wykonany": zrobione,
            "brak_tekstu": bez_tekstu, "bledy_odczytu": bledy}


def main() -> None:
    d = dane()
    cp = d.parent / "results" / "ocr_noc_triaz.json"
    cache = json.loads(cp.read_text(encoding="utf-8")) if cp.exists() else {}
    r = kolejka(d, cache)
    out = ROOT / "results" / "kolejka_ocr_rozp.json"
    out.parent.mkdir(exist_ok=True)
    out.write_text(json.dumps(r, ensure_ascii=False, indent=1), encoding="utf-8")
    print(out, "skany:", len(r["skany_do_ocr"]), "brak tekstu:", r["brak_tekstu"], "ocr wykonany:", r["ocr_wykonany"])


if __name__ == "__main__":
    main()
