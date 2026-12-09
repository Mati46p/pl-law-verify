# Szkielet przebiegu: gen_lean -> lake build -> graph -> results/meta.json.
# Uzycie: ./run.ps1 [--offline|--fresh]   (domyslnie --offline)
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
foreach ($a in $args) {
    switch ($a) {
        '--offline' { $tryb = 'offline' }
        '--fresh' { $tryb = 'fresh' }
        default { Write-Host "Nieznana flaga: $a" -ForegroundColor Red; exit 2 }
    }
}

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
    foreach ($k in "samples/$plik.html", "data/html/$plik.html") { if (Test-Path $k) { return $k } }
    throw "Brak tekstu aktu $plik (samples/ ani data/html/)"
}

try {
    if ($tryb -eq 'fresh') {
        Krok 'fetch_acts' $py @('tools/fetch_acts.py')
        Krok 'fetch_texts' $py @('tools/fetch_texts.py')
    }
    # wszystkie akty z data/html (+ samples) -> PlLaw/Acts/*.lean, results/faults.json
    Krok 'build_all' $py @('tools/build_all.py')
    Krok 'lake_build' 'pwsh' @('-NoProfile', '-Command', 'lake build 2>&1 | Tee-Object results/lake.log; exit $LASTEXITCODE')
    Krok 'build_times' $py @('tools/build_all.py', '--times', 'results/lake.log')
    foreach ($w in $akty) {
        Krok "graph_$($w[0])" $py @('tools/graph.py', (Html $w[0]), '--eli', $w[1])
    }
} catch {
    Write-Host $_ -ForegroundColor Red
    exit 1
}

$commit = (git rev-parse HEAD 2>$null); if (-not $commit) { $commit = 'nieznany' }
$meta = [ordered]@{
    data       = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
    lean       = (Get-Content lean-toolchain -Raw).Trim()
    git_commit = $commit
    tryb       = $tryb
    czasy_s    = $czasy
}
$meta | ConvertTo-Json -Depth 3 | Set-Content results/meta.json -Encoding utf8
Write-Host 'Gotowe: results/meta.json'
