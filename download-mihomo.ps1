# Downloads mihomo (pinned version) and verifies its SHA256.
# Messages are ASCII on purpose: Windows PowerShell 5.1 mangles UTF-8 without BOM.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$url  = 'https://github.com/MetaCubeX/mihomo/releases/download/v1.19.34/mihomo-windows-amd64-compatible-v1.19.34.zip'
$want = 'cd6738d4648cc1a5f48049a1343b697ab510889d648f045c5c780fc1ab443a79'
$zip  = Join-Path $PSScriptRoot 'mihomo.zip'

if (Test-Path (Join-Path $PSScriptRoot 'mihomo.exe')) {
    Write-Host 'mihomo.exe already present - nothing to download.'
    exit 0
}

Write-Host 'Downloading mihomo (~22 MB)...'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-WebRequest -Uri $url -OutFile $zip -UseBasicParsing

$got = (Get-FileHash $zip -Algorithm SHA256).Hash.ToLower()
if ($got -ne $want) {
    Write-Host 'SHA256 MISMATCH - wrong file, aborted.'
    Write-Host "  expected: $want"
    Write-Host "  got:      $got"
    Remove-Item $zip -Force
    exit 1
}
Write-Host 'Checksum OK.'

Expand-Archive -Path $zip -DestinationPath $PSScriptRoot -Force
$exe = Get-ChildItem -Path $PSScriptRoot -Filter 'mihomo-windows-amd64-compatible.exe' | Select-Object -First 1
if (-not $exe) { Write-Host 'Expected exe not found in archive.'; exit 1 }
Move-Item $exe.FullName (Join-Path $PSScriptRoot 'mihomo.exe') -Force
Remove-Item $zip -Force

Write-Host 'Done: mihomo.exe is next to the scripts.'
