[CmdletBinding(SupportsShouldProcess=$true)]
param([switch]$Replace)
$ErrorActionPreference = 'Stop'
$source = Join-Path $PSScriptRoot 'pets\bitcoin-zarabara'
$manifest = Get-Content -LiteralPath (Join-Path $source 'pet.json') -Raw | ConvertFrom-Json
if ($manifest.id -ne 'bitcoin-zarabara' -or $manifest.spriteVersionNumber -ne 2 -or $manifest.spritesheetPath -ne 'spritesheet.webp') { throw 'Неверный манифест питомца' }
$hashFile = Join-Path $PSScriptRoot 'SHA256.json'
$hashes = Get-Content -LiteralPath $hashFile -Raw | ConvertFrom-Json
foreach ($name in @('pet.json','spritesheet.webp')) {
    $actual = (Get-FileHash -LiteralPath (Join-Path $source $name) -Algorithm SHA256).Hash
    if ($actual -ne $hashes.$name) { throw "Контрольная сумма не совпала: $name" }
}
$codexPetHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path ([Environment]::GetFolderPath('UserProfile')) '.codex' }
$dest = Join-Path $codexPetHome 'pets\bitcoin-zarabara'
if ((Test-Path -LiteralPath $dest) -and -not $Replace) { throw 'Питомец уже существует. Для замены с резервной копией используйте -Replace.' }
if ($PSCmdlet.ShouldProcess($dest,'Установить BITCOIN ZARABARA')) {
    if (Test-Path -LiteralPath $dest) {
        $save = Join-Path $codexPetHome ('pet-backups\bitcoin-zarabara-' + (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
        New-Item -ItemType Directory -Path $save | Out-Null
        Copy-Item -LiteralPath $dest -Destination (Join-Path $save 'package') -Recurse
    }
    New-Item -ItemType Directory -Path $dest -Force | Out-Null
    foreach ($name in @('pet.json','spritesheet.webp')) { Copy-Item -LiteralPath (Join-Path $source $name) -Destination (Join-Path $dest $name) -Force }
    Write-Output "Установлено: $dest. Выберите BITCOIN ZARABARA в интерфейсе приложения."
}
