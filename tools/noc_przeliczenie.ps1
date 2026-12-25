# Nocne przeliczenie 6129 ustaw (#104): fetch_brak_tekstu -> dowod_aktualnosci -> tekst_aktualny -> nakladka/uruchom
#   -> tekst_aktualny --po-nakladce -> zgodnosc_tytulu -> build_all -> gen_ext_lean -> pokrycie_6129 (po build_all: czyta PlLaw/Acts) -> bramka.
# --silnik: dodatkowo weryfikacja_nakladki (pomiar silnika #101, informacja w bramce, nie kryterium).
# Bez lake build i bez OCR obok (RAM). Logi i podsumowanie: results/noc/.
# Uzycie: ./tools/noc_przeliczenie.ps1 [--proba] [--po-silniku] [--silnik] [--od KROK]   (--proba: limit 20 tam, gdzie skrypt go ma)
# --od KROK: wznowienie od wskazanego kroku po przerwanym biegu (np. --od build_all); wczesniejsze kroki musza byc skonczone.
$ErrorActionPreference = 'Stop'
# laptop nie usypia w trakcie biegu (2026-12-24: krok 15 min trwal 39 min); blokada znika razem z tym procesem
Add-Type -Namespace Noc -Name Zasilanie -MemberDefinition '[DllImport("kernel32.dll")] public static extern uint SetThreadExecutionState(uint f);'
[void][Noc.Zasilanie]::SetThreadExecutionState([uint32]2147483649)
Set-Location (Split-Path $PSScriptRoot -Parent)
$proba = $args -contains '--proba'

$zajete = Get-CimInstance Win32_Process |
    Where-Object { $_.CommandLine -match 'ocr_uklad|lake(\.exe)?\s+build' -and $_.ProcessId -ne $PID }
if ($zajete) {
    Write-Host "STOP: dziala OCR albo lake build (PID $($zajete.ProcessId -join ', '))" -ForegroundColor Red
    exit 3
}

$data = Get-Date -Format 'yyyy-MM-dd_HHmm'
New-Item -ItemType Directory -Force results/noc | Out-Null
$lim = if ($proba) { @('--limit', '20') } else { @() }
$kroki = @(
    @('fetch_brak_tekstu', @()),
    @('tekst_u', @('--naglowki')),
    @('dowod_aktualnosci', @()),
    @('tekst_aktualny', $lim),
    @('nakladka/uruchom', @()),
    @('tekst_aktualny', (@('--po-nakladce') + $lim)),
    @('zgodnosc_tytulu', @()),
    @('build_all', @()),
    @('gen_ext_lean', @()),
    @('graph_all', @()),
    @('gen_cycles_lean', @()),
    @('pokrycie_6129', @()),
    @('weryfikacja_nakladki', $lim),
    @('bramka_danych', @('--docs'))
)
if ($args -notcontains '--silnik' -and $args -notcontains '--po-silniku') { $kroki = $kroki | Where-Object { $_[0] -ne 'weryfikacja_nakladki' } }
if ($proba) { $kroki = $kroki | Where-Object { $_[0] -in 'tekst_aktualny', 'weryfikacja_nakladki' } }
# --po-silniku: powtorka tylko krokow zaleznych od silnika nakladki (po zmianie silnika)
if ($args -contains '--po-silniku') { $kroki = $kroki | Where-Object { $_[0] -in 'tekst_aktualny', 'nakladka/uruchom', 'weryfikacja_nakladki', 'bramka_danych' } }

$od = [array]::IndexOf($args, '--od')
if ($od -ge 0) {
    $start = [array]::IndexOf(@($kroki | ForEach-Object { $_[0] }), $args[$od + 1])
    if ($start -lt 0) { Write-Host "STOP: nieznany krok po --od: $($args[$od + 1])" -ForegroundColor Red; exit 2 }
    $kroki = @($kroki)[$start..(@($kroki).Count - 1)]
}

$wyniki = @()
foreach ($k in $kroki) {
    $nazwa, $arg = $k
    $log = "results/noc/${data}_$($nazwa -replace '/', '_')$($arg -join '').log"
    Write-Host "== $nazwa $($arg -join ' ')"
    $t = [Diagnostics.Stopwatch]::StartNew()
    & python "tools/$nazwa.py" @arg *>&1 | Tee-Object -FilePath $log | Select-Object -Last 3
    $kod = $LASTEXITCODE
    $wyniki += [ordered]@{ krok = $nazwa; kod = $kod; sekundy = [int]$t.Elapsed.TotalSeconds }
    # bramka: kod 1 = czerwona, to wynik; pozostale kroki: kod != 0 przerywa
    if ($kod -ne 0 -and -not ($nazwa -eq 'bramka_danych' -and $kod -eq 1)) {
        Write-Host "BLAD: $nazwa kod $kod, log $log" -ForegroundColor Red
        break
    }
}

$pods = [ordered]@{ start = $data; proba = $proba; kroki = $wyniki }
if (Test-Path results/bramka_danych.json) {
    $pods.bramka = Get-Content results/bramka_danych.json -Raw | ConvertFrom-Json
}
$pods | ConvertTo-Json -Depth 8 | Set-Content "results/noc/${data}_podsumowanie.json" -Encoding utf8
if ($wyniki[-1].kod -ne 0 -and $wyniki[-1].krok -ne 'bramka_danych') { exit 1 }
exit 0
