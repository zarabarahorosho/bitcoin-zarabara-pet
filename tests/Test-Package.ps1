$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$packageRoot = Join-Path $repoRoot 'pets\bitcoin-zarabara'
$manifest = Get-Content -LiteralPath (Join-Path $packageRoot 'pet.json') -Raw | ConvertFrom-Json
if ($manifest.id -ne 'bitcoin-zarabara' -or $manifest.spriteVersionNumber -ne 2 -or $manifest.spritesheetPath -ne 'spritesheet.webp') { throw 'Unexpected pet manifest' }
$hashes = Get-Content -LiteralPath (Join-Path $repoRoot 'SHA256.json') -Raw | ConvertFrom-Json
foreach ($name in @('pet.json','spritesheet.webp')) {
    if ((Get-FileHash -LiteralPath (Join-Path $packageRoot $name) -Algorithm SHA256).Hash -ne $hashes.$name) { throw "Hash mismatch: $name" }
}
$states = @('idle','running-right','running-left','waving','jumping','failed','waiting','running','review')
foreach ($state in $states) {
    $preview = Join-Path $repoRoot "previews\$state.gif"
    if (-not (Test-Path -LiteralPath $preview) -or (Get-Item -LiteralPath $preview).Length -lt 100) { throw "Missing preview: $state" }
}
$installer = Join-Path $repoRoot 'Install-Pet.ps1'
$tokens = $null; $parseErrors = $null
[System.Management.Automation.Language.Parser]::ParseFile($installer,[ref]$tokens,[ref]$parseErrors) | Out-Null
if ($parseErrors.Count) { throw 'Installer syntax error' }
$testHome = Join-Path ([IO.Path]::GetTempPath()) ('bitcoin-pet-check-' + [guid]::NewGuid().ToString('N'))
$previousHome = $env:CODEX_HOME
try {
    $env:CODEX_HOME = $testHome
    & $installer -WhatIf
    if (Test-Path -LiteralPath $testHome) { throw 'WhatIf unexpectedly wrote files' }
    & $installer
    $dest = Join-Path $testHome 'pets\bitcoin-zarabara'
    foreach ($name in @('pet.json','spritesheet.webp')) {
        if ((Get-FileHash -LiteralPath (Join-Path $dest $name) -Algorithm SHA256).Hash -ne $hashes.$name) { throw "Install copy mismatch: $name" }
    }
    $refused = $false
    try { & $installer } catch { $refused = $true }
    if (-not $refused) { throw 'Installer replaced an existing package without -Replace' }
    & $installer -Replace
    $savedManifests = @(Get-ChildItem -LiteralPath (Join-Path $testHome 'pet-backups') -Recurse -Filter 'pet.json')
    if ($savedManifests.Count -ne 1) { throw 'Missing replacement backup' }
    foreach ($name in @('pet.json','spritesheet.webp')) {
        $savedFile = Join-Path $savedManifests[0].Directory.FullName $name
        if ((Get-FileHash -LiteralPath $savedFile -Algorithm SHA256).Hash -ne $hashes.$name) { throw "Backup mismatch: $name" }
    }
    Write-Output 'PASS: hashes, manifest, previews, syntax, WhatIf, install, overwrite protection and backup'
} finally {
    $env:CODEX_HOME = $previousHome
    $absoluteTest = [IO.Path]::GetFullPath($testHome)
    $temporaryRoot = [IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd('\') + '\'
    if (-not $absoluteTest.StartsWith($temporaryRoot,[StringComparison]::OrdinalIgnoreCase) -or [IO.Path]::GetFileName($absoluteTest) -notlike 'bitcoin-pet-check-*') { throw 'Unexpected cleanup target' }
    if (Test-Path -LiteralPath $absoluteTest) { Remove-Item -LiteralPath $absoluteTest -Recurse -Force }
}
