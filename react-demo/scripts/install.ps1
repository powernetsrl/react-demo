Param(
  [string]$Version = "latest"
)

$ErrorActionPreference = "Stop"
$AppName = "react-demo"
$InstallDir = "C:\$AppName\www"

Write-Host "==> Installazione $AppName ($Version)"

$release = if ($Version -eq "latest") {
  Invoke-RestMethod -Uri "https://api.github.com/repos/powernetsrl/react-demo/releases/latest"
} else {
  Invoke-RestMethod -Uri "https://api.github.com/repos/powernetsrl/react-demo/releases/tags/$Version"
}

$asset = $release.assets | Where-Object { $_.name -eq "build.zip" } | Select-Object -First 1
if (-not $asset) { throw "Asset build.zip non trovato nel release." }

$Tmp = New-Item -ItemType Directory -Path ([System.IO.Path]::Combine([System.IO.Path]::GetTempPath(), [System.IO.Path]::GetRandomFileName()))
$zipPath = Join-Path $Tmp.FullName "build.zip"
Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $zipPath
Expand-Archive -Path $zipPath -DestinationPath $Tmp.FullName -Force

New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
Get-ChildItem -Path (Join-Path $Tmp.FullName "dist") | Copy-Item -Destination $InstallDir -Recurse -Force

Write-Host "==> File copiati in $InstallDir"
Write-Host "Servi i file con IIS o (sviluppo): npx serve $InstallDir"