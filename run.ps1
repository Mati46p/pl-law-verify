# Przebieg: [fetch] -> build_all -> gen_ext_lean -> graph_all -> gen_cycles_lean -> lake build
#           -> graph (Kodeks cywilny) -> report -> results/meta.json.
# Uzycie: ./run.ps1 [--samples|--offline|--fresh|verify]   (domyslnie --offline)
#   --samples  tylko samples/ (bez pobierania; uzywane w CI)
#   --offline  gdy brak data/html, pobiera migawke z LEAN_PL_LAW_SNAPSHOT_URL albo pliku SNAPSHOT_URL
#   --fresh    pobiera akty i teksty z API Sejmu (tools/fetch_*.py)
#   verify     --samples, potem pytest (tests, tools/tests) i z3_check.py; kod != 0 przy bledzie
# Katalog danych: LEAN_PL_LAW_DATA (domyslnie ./data). Kod != 0 przy bledzie dowolnego kroku.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$env:PATH = (Join-Path $HOME '.elan/bin') + [IO.Path]::PathSeparator + $env:PATH
$py = $null
foreach ($c in 'python3', 'python') {
    & $c -c 'import sys' *> $null
    if ($?) { $py = $c; break }
}
if (-not $py) { Write-Host 'Brak Pythona' -ForegroundColor Red; exit 1 }

$tryb = 'offline'
$verify = $false
foreach ($a in $args) {
    switch ($a) {
        '--offline' { $tryb = 'offline' }
        '--fresh' { $tryb = 'fresh' }
        '--samples' { $tryb = 'samples' }
        'verify' { $tryb = 'samples'; $verify = $true }
        default { Write-Host "Nieznana flaga: $a" -ForegroundColor Red; exit 2 }
    }
}

if (-not $env:LEAN_PL_LAW_DATA) { $env:LEAN_PL_LAW_DATA = Join-Path $PSScriptRoot 'data' }
$dane = $env:LEAN_PL_LAW_DATA
$sm = @(); $ba = @()
if ($tryb -eq 'samples') { $sm = @('--samples'); $ba = @('--samples-only') }

# graf odeslan: tylko Kodeks cywilny; plik html | ELI | tytul
$akty = @(, @('2024_1061', 'DU/2024/1061', 'Kodeks cywilny (t.j.)'))

New-Item -ItemType Directory -Force results | Out-Null
$czasy = [ordered]@{}
function Krok([string]$nazwa, [string]$exe, [string[]]$argumenty) {
    Write-Host "== $nazwa"
    $t0 = Get-Date
    & $exe @argumenty
    if ($LASTEXITCODE -ne 0) { throw "Krok $nazwa zakonczony kodem $LASTEXITCODE" }
    $czasy[$nazwa] = [int]((Get-Date) - $t0).TotalSeconds
}
function Html([string]$plik) {
    foreach ($k in "samples/$plik.html", (Join-Path $dane "html/$plik.html")) { if (Test-Path $k) { return $k } }
    throw "Brak tekstu aktu $plik (samples/ ani data/html/)"
}
function PobierzMigawke {
    $url = $env:LEAN_PL_LAW_SNAPSHOT_URL
    if (-not $url -and (Test-Path SNAPSHOT_URL)) { $url = ((Get-Content SNAPSHOT_URL -TotalCount 1) | Out-String).Trim() }
    if (-not $url) {
        throw 'Brak data/html i brak adresu migawki: ustaw LEAN_PL_LAW_SNAPSHOT_URL albo wpisz URL do pliku SNAPSHOT_URL (patrz REPRODUCE.md); albo uzyj --samples / --fresh'
    }
    & $py tools/snapshot.py unpack $url
    if ($LASTEXITCODE -ne 0) { throw "Pobranie migawki zakonczone kodem $LASTEXITCODE" }
}

# verify generuje PlLaw/ i results/ z probki, a to pliki sledzone: po przebiegu wracaja do wersji z HEAD,
# wiec verify nie rusza drzewa z lokalnymi zmianami w tych katalogach
if ($verify -and (git status --porcelain --untracked-files=no -- PlLaw results)) {
    Write-Host 'verify: PlLaw/ lub results/ ma niezacommitowane zmiany, przerywam' -ForegroundColor Red
    exit 2
}

try {
    if ($tryb -eq 'fresh') {
        Krok 'fetch_acts' $py @('tools/fetch_acts.py')
        Krok 'fetch_texts' $py @('tools/fetch_texts.py')
    } elseif ($tryb -eq 'offline' -and -not (Get-ChildItem (Join-Path $dane 'html') -Filter *.html -ErrorAction SilentlyContinue | Select-Object -First 1)) {
        Write-Host '== migawka'
        PobierzMigawke
    }
    Krok 'build_all' $py (@('tools/build_all.py') + $ba)
    Krok 'gen_ext_lean' $py (@('tools/gen_ext_lean.py') + $sm)
    Krok 'graph_all' $py (@('tools/graph_all.py') + $sm)
    Krok 'gen_cycles_lean' $py @('tools/gen_cycles_lean.py')
    # 4 watki lean: domyslnie ~16 procesow po ~1 GB RAM wywracalo rownolegly OCR (2026-12-11); nadpisz LEAN_NUM_THREADS
    if (-not $env:LEAN_NUM_THREADS) { $env:LEAN_NUM_THREADS = '4' }
    Krok 'lake_build' 'pwsh' @('-NoProfile', '-Command', 'lake build 2>&1 | Tee-Object results/lake.log; exit $LASTEXITCODE')
    Krok 'build_times' $py @('tools/build_all.py', '--times', 'results/lake.log')
    foreach ($w in $akty) {
        Krok "graph_$($w[0])" $py @('tools/graph.py', (Html $w[0]), '--eli', $w[1])
    }

    $commit = (git rev-parse HEAD 2>$null); if (-not $commit) { $commit = 'nieznany' }
    $infoArgs = @('tools/snapshot.py', 'info'); if ($tryb -eq 'samples') { $infoArgs += '--samples' }
    $info = (& $py @infoArgs | Out-String) | ConvertFrom-Json
    if ($LASTEXITCODE -ne 0) { throw 'snapshot.py info zakonczony bledem' }
    $meta = [ordered]@{
        data         = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
        lean         = (Get-Content lean-toolchain -Raw).Trim()
        git_commit   = $commit
        tryb         = $tryb
        migawka      = $info.migawka
        liczba_aktow = $info.liczba_aktow
        czasy_s      = $czasy
    }
    $meta | ConvertTo-Json -Depth 3 | Set-Content results/meta.json -Encoding utf8
    # raport czyta meta.json, wiec powstaje po nim
    & $py tools/report.py
    if ($LASTEXITCODE -ne 0) { throw "report.py zakonczony kodem $LASTEXITCODE" }
    & $py tools/prawo_dane.py
    if ($LASTEXITCODE -ne 0) { throw "prawo_dane.py zakonczony kodem $LASTEXITCODE" }
    & $py tools/prawo_html.py
    if ($LASTEXITCODE -ne 0) { throw "prawo_html.py zakonczony kodem $LASTEXITCODE" }
    if ($verify) {
        Write-Host '== verify: pytest'
        $katalogi = @('tests', 'tools/tests') | Where-Object { Test-Path $_ }
        if ($katalogi) {
            & $py -m pytest -q @katalogi
            if ($LASTEXITCODE -ne 0) { throw "pytest zakonczony kodem $LASTEXITCODE" }
        } else {
            Write-Host 'pytest: brak katalogow testow, pomijam'
        }
        Write-Host '== verify: kandydaci'
        if (Test-Path 'data/norms/kc_535_602.json') {
            & $py tools/waliduj_normy.py
            if ($LASTEXITCODE -ne 0) { throw "waliduj_normy.py zakonczony kodem $LASTEXITCODE" }
            & $py tools/z3_check.py
            if ($LASTEXITCODE -ne 0) { throw "z3_check.py zakonczony kodem $LASTEXITCODE" }
        } else {
            Write-Host 'z3: brak danych, pomijam'
        }
        Write-Host 'Verify zielone'
    }
} catch {
    Write-Host $_ -ForegroundColor Red
    exit 1
} finally {
    if ($verify) { git checkout -- PlLaw results; git clean -fdq -- results/z3 results/prawo }
}
Write-Host 'Gotowe: results/meta.json, results/report.html'
