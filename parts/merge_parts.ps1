$ErrorActionPreference = "Stop"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$outDir = Split-Path -Parent $scriptDir
$manifest = Get-Content (Join-Path $scriptDir "manifest.json") -Raw -Encoding UTF8 | ConvertFrom-Json

foreach ($prop in $manifest.bundles.PSObject.Properties) {
    $targetName = $prop.Name
    $meta = $prop.Value
    $outPath = Join-Path $outDir $targetName
    Write-Host "Menggabungkan $($meta.parts.Count) part -> $targetName ..." -ForegroundColor Cyan
    $outStream = [System.IO.File]::Create($outPath)
    try {
        foreach ($part in $meta.parts) {
            $partPath = Join-Path $scriptDir $part.file
            if (-not (Test-Path $partPath)) { throw "Part tidak ditemukan: $partPath" }
            $inStream = [System.IO.File]::OpenRead($partPath)
            try { $inStream.CopyTo($outStream) } finally { $inStream.Dispose() }
        }
    } finally {
        $outStream.Dispose()
    }
    $actual = (Get-FileHash -Path $outPath -Algorithm SHA256).Hash.ToLower()
    if ($actual -ne $meta.sha256.ToLower()) {
        throw "SHA-256 tidak cocok untuk $targetName ($actual vs $($meta.sha256))"
    }
    Write-Host "  [OK] $targetName ($($meta.size_mb) MB) | SHA-256 valid" -ForegroundColor Green
}
