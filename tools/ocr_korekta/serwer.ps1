# Start llama-server (OpenAI-compatible) dla korekty OCR.
# -Model bielik|pllum-iq2|pllum-iq3 ; -Draft none|q8|bf16 (draft DFlash2 tylko z bielik)
param(
    [ValidateSet('bielik','pllum-iq2','pllum-iq3')][string]$Model = 'bielik',
    [ValidateSet('none','q8','bf16')][string]$Draft = 'none',
    [int]$Port = 21002,
    [int]$Ctx = 4096,
    [int]$DraftMax = 15,
    [string]$Modele = 'C:\models',
    [string]$Runtime = 'C:\models\runtime\llama-b13171'
)
$pliki = @{
    'bielik'    = 'Bielik-11B-v3.2-Instruct.Q4_K_M.gguf'
    'pllum-iq2' = 'PLLuM-12B-instruct-2512.i1-IQ2_S.gguf'
    'pllum-iq3' = 'PLLuM-12B-instruct-2512.i1-IQ3_M.gguf'
}
if ($Draft -ne 'none' -and $Model -ne 'bielik') { throw 'Draft DFlash2 jest dla Bielika; PLLuM tylko z -Draft none' }
$glowny = Join-Path $Modele $pliki[$Model]
$argv = @('-m', $glowny, '-ngl', '99', '-c', $Ctx, '--host', '127.0.0.1', '--port', $Port, '--parallel', '1', '-fa', 'on', '--no-webui')
if ($Draft -ne 'none') {
    $d = Join-Path $Modele "Bielik-11B-v3.2-DFlash2.$(if ($Draft -eq 'q8') {'Q8_0'} else {'bf16'}).gguf"
    $argv += @('-md', $d, '-ngld', '99', '--spec-type', 'draft-dflash', '--spec-draft-n-max', $DraftMax)
}
& (Join-Path $Runtime 'llama-server.exe') @argv
