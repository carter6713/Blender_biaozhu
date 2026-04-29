$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$manifestPath = Join-Path $repoRoot "RELEASES.json"
$items = Get-Content -LiteralPath $manifestPath -Encoding UTF8 | ConvertFrom-Json

foreach ($item in $items) {
    $filePath = Join-Path $repoRoot $item.file
    if (!(Test-Path -LiteralPath $filePath)) {
        throw "Missing file: $($item.file)"
    }

    $actualHash = (Get-FileHash -LiteralPath $filePath -Algorithm SHA256).Hash.ToLower()
    if ($actualHash -ne $item.sha256) {
        throw "Hash mismatch: $($item.file)`nExpected: $($item.sha256)`nActual:   $actualHash"
    }

    $actualSize = (Get-Item -LiteralPath $filePath).Length
    if ($actualSize -ne [int64]$item.size_bytes) {
        throw "Size mismatch: $($item.file)`nExpected: $($item.size_bytes)`nActual:   $actualSize"
    }

    Write-Host "OK $($item.file)"
}

Write-Host "All dist files verified."
