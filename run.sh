#!/usr/bin/env bash
# Szkielet przebiegu: gen_lean -> lake build -> graph -> results/meta.json.
# Uzycie: ./run.sh [--offline|--fresh]   (domyslnie --offline)
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
export PATH="$HOME/.elan/bin:$PATH"
PY=""
for c in python3 python; do
  if "$c" -c "import sys" >/dev/null 2>&1; then PY="$c"; break; fi
done
[ -n "$PY" ] || { echo "Brak Pythona" >&2; exit 1; }

TRYB=offline
for a in "$@"; do
  case "$a" in
    --offline) TRYB=offline ;;
    --fresh) TRYB=fresh ;;
    *) echo "Nieznana flaga: $a" >&2; exit 2 ;;
  esac
done

# graf odeslan: tylko Kodeks cywilny; plik html | ELI | tytul
AKTY=("2024_1061|DU/2024/1061|Kodeks cywilny (t.j.)")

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
  [ -f "$p" ] || p="data/html/$1.html"
  [ -f "$p" ] || { echo "Brak tekstu aktu $1 (samples/ ani data/html/)" >&2; return 1; }
  echo "$p"
}

if [ "$TRYB" = fresh ]; then
  krok fetch_acts "$PY" tools/fetch_acts.py
  krok fetch_texts "$PY" tools/fetch_texts.py
fi

# wszystkie akty z data/html (+ samples) -> PlLaw/Acts/*.lean, results/faults.json
krok build_all "$PY" tools/build_all.py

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
printf '{\n "data": "%s",\n "lean": "%s",\n "git_commit": "%s",\n "tryb": "%s",\n "czasy_s": {%s}\n}\n' \
  "$DATA" "$LEAN" "$COMMIT" "$TRYB" "$CZASY" > results/meta.json
echo "Gotowe: results/meta.json"
