"""Maly klient lokalnego serwera LLM (llama-server, OpenAI-compatible) do korekty OCR."""
from __future__ import annotations

import json
import os
import urllib.request

ADRES = os.environ.get("OCR_LLM_URL", "http://127.0.0.1:21002")
INSTRUKCJA = "Popraw tylko błędy OCR, zwróć tekst."


def popraw(prompt: str, gramatyka: str | None = None, max_tokens: int = 256,
           pelna_odpowiedz: bool = False, timeout: float = 300.0, json_schema: dict | None = None):
    """Wysyla prompt do /v1/chat/completions (temperatura 0).

    gramatyka: opcjonalna gramatyka GBNF (rozszerzenie llama-server).
    json_schema: schemat JSON; llama-server zamienia go na gramatyke (wymuszony format).
    pelna_odpowiedz=True zwraca caly JSON (z polem timings), inaczej sam tekst.
    """
    cialo = {
        "messages": [{"role": "user", "content": prompt}],
        "temperature": 0,
        "max_tokens": max_tokens,
        "stream": False,
    }
    if gramatyka:
        cialo["grammar"] = gramatyka
    if json_schema:
        cialo["json_schema"] = json_schema
    req = urllib.request.Request(
        ADRES.rstrip("/") + "/v1/chat/completions",
        data=json.dumps(cialo).encode("utf-8"),
        headers={"Content-Type": "application/json"},
    )
    with urllib.request.urlopen(req, timeout=timeout) as r:
        dane = json.load(r)
    if pelna_odpowiedz:
        return dane
    return dane["choices"][0]["message"]["content"]
