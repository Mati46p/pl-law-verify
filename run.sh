#!/usr/bin/env bash
# Przebieg: [fetch] -> build_all -> gen_ext_lean -> graph_all -> gen_cycles_lean -> lake build
#           -> graph (Kodeks cywilny) -> report -> results/meta.json.
# Uzycie: ./run.sh [--samples|--offline|--fresh|verify]   (domyslnie --offline)
#   --samples  tylko samples/ (bez pobierania; uzywane w CI)
#   --offline  gdy brak data/html, pobiera migawke z LEAN_PL_LAW_SNAPSHOT_URL albo pliku SNAPSHOT_URL
#   --fresh    pobiera akty i teksty z API Sejmu (tools/fetch_*.py)
#   verify     --samples, potem pytest (tests, tools/tests) i z3_check.py; kod != 0 przy bledzie
# Katalog danych: LEAN_PL_LAW_DATA (domyslnie ./data). Kod != 0 przy bledzie dowolnego kroku.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
export PATH="$HOME/.elan/bin:$PATH"
PY=""
for c in python3 python; do
  if "$c" -c "import sys" >/dev/null 2>&1; then PY="$c"; break; fi
done
[ -n "$PY" ] || { echo "Brak Pythona" >&2; exit 1; }

TRYB=offline
VERIFY=0
for a in "$@"; do
  case "$a" in
    --offline) TRYB=offline ;;
    --fresh) TRYB=fresh ;;
    --samples) TRYB=samples ;;
    verify) TRYB=samples; VERIFY=1 ;;
    *) echo "Nieznana flaga: $a" >&2; exit 2 ;;
  esac
done

export LEAN_PL_LAW_DATA="${LEAN_PL_LAW_DATA:-$PWD/data}"
if [ "$TRYB" = samples ]; then
  SM=(--samples)           # gen_ext_lean, graph_all
  BA=(--samples-only)      # build_all
else
  SM=(); BA=()
fi

# graf odeslan: tylko Kodeks cywilny; plik html | ELI | tytul
AKTY=("2024_1061|DU/2024/1061|Kodeks cywilny (t.j.)")

# verify generuje PlLaw/ i results/ z probki, a to pliki sledzone: po przebiegu wracaja do wersji z HEAD,
# wiec verify nie rusza drzewa z lokalnymi zmianami w tych katalogach
if [ "$VERIFY" = 1 ]; then
  if [ -n "$(git status --porcelain --untracked-files=no -- PlLaw results)" ]; then
    echo "verify: PlLaw/ lub results/ ma niezacommitowane zmiany, przerywam" >&2; exit 2
  fi
  trap 'git checkout -- PlLaw results || true; git clean -fdq -- results/z3 results/prawo || true' EXIT
fi

mkdir -p results
CZASY=""
krok() {  # krok <nazwa> <komenda...>
  local n="$1"; shift
  local t0=$SECONDS
  echo "== $n"
  "$@"
  CZASY="$CZASY${CZASY:+,}\"$n\":$((SECONDS - t0))"
}

html_aktu() {
  local p="samples/$1.html"
  [ -f "$p" ] || p="$LEAN_PL_LAW_DATA/html/$1.html"
  [ -f "$p" ] || { echo "Brak tekstu aktu $1 (samples/ ani data/html/)" >&2; return 1; }
  echo "$p"
}

pobierz_migawke() {
  local url="${LEAN_PL_LAW_SNAPSHOT_URL:-}"
  if [ -z "$url" ] && [ -f SNAPSHOT_URL ]; then url="$(head -n1 SNAPSHOT_URL | tr -d '\r\n ')"; fi
  if [ -z "$url" ]; then
    echo "Brak data/html i brak adresu migawki: ustaw LEAN_PL_LAW_SNAPSHOT_URL albo wpisz URL do pliku SNAPSHOT_URL (patrz REPRODUCE.md); albo uzyj --samples / --fresh" >&2
    return 1
  fi
  "$PY" tools/snapshot.py unpack "$url"
}

case "$TRYB" in
  fresh)
    krok fetch_acts "$PY" tools/fetch_acts.py
    krok fetch_texts "$PY" tools/fetch_texts.py ;;
  offline)
    if ! compgen -G "$LEAN_PL_LAW_DATA/html/*.html" >/dev/null; then krok migawka pobierz_migawke; fi ;;
esac

krok build_all "$PY" tools/build_all.py "${BA[@]}"
krok gen_ext_lean "$PY" tools/gen_ext_lean.py "${SM[@]}"
krok graph_all "$PY" tools/graph_all.py "${SM[@]}"
krok gen_cycles_lean "$PY" tools/gen_cycles_lean.py

# 4 watki lean: domyslnie ~16 procesow po ~1 GB RAM wywracalo rownolegly OCR (2026-12-11); nadpisz LEAN_NUM_THREADS
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-4}"
krok lake_build bash -c 'lake build 2>&1 | tee results/lake.log; exit "${PIPESTATUS[0]}"'
krok build_times "$PY" tools/build_all.py --times results/lake.log

for w in "${AKTY[@]}"; do
  IFS='|' read -r plik eli tytul <<<"$w"
  html="$(html_aktu "$plik")"
  krok "graph_$plik" "$PY" tools/graph.py "$html" --eli "$eli"
done

COMMIT="$(git rev-parse HEAD 2>/dev/null || echo nieznany)"
LEAN="$(tr -d '\r\n' < lean-toolchain)"
DATA="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
if [ "$TRYB" = samples ]; then INFO="$("$PY" tools/snapshot.py info --samples)"; else INFO="$("$PY" tools/snapshot.py info)"; fi
MIG="$("$PY" -c 'import json,sys; print(json.loads(sys.argv[1])["migawka"])' "$INFO")"
NAKT="$("$PY" -c 'import json,sys; print(json.loads(sys.argv[1])["liczba_aktow"])' "$INFO")"
printf '{\n "data": "%s",\n "lean": "%s",\n "git_commit": "%s",\n "tryb": "%s",\n "migawka": "%s",\n "liczba_aktow": %s,\n "czasy_s": {%s}\n}\n' \
  "$DATA" "$LEAN" "$COMMIT" "$TRYB" "$MIG" "$NAKT" "$CZASY" > results/meta.json
# raport czyta meta.json, wiec powstaje po nim
"$PY" tools/report.py
"$PY" tools/prawo_dane.py
"$PY" tools/prawo_html.py

if [ "$VERIFY" = 1 ]; then
  echo "== verify: pytest"
  KAT=()
  for d in tests tools/tests; do
    if [ -d "$d" ]; then KAT+=("$d"); fi
  done
  if [ "${#KAT[@]}" -gt 0 ]; then
    "$PY" -m pytest -q "${KAT[@]}"
  else
    echo "pytest: brak katalogow testow, pomijam"
  fi
  echo "== verify: kandydaci"
  if [ -f data/norms/kc_535_602.json ]; then
    "$PY" tools/waliduj_normy.py
    "$PY" tools/z3_check.py
  else
    echo "z3: brak danych, pomijam"
  fi
  echo "Verify zielone"
fi
echo "Gotowe: results/meta.json, results/report.html"
