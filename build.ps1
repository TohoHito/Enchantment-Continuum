
param(
    [string]$Version = "0.1.0-alpha"
)

$ErrorActionPreference = "Stop"

$Root = $PSScriptRoot
$OutputDir = Join-Path $Root "dist"
$StageDir = Join-Path $OutputDir "staging"
$ZipPath = Join-Path $OutputDir "enchantment_continuum-$Version.zip"

# 配布対象
$Files = @(
    "pack.mcmeta",
    "pack.png",
    "data"
)

# 出力先を準備
New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null

if (Test-Path $StageDir) {
    Remove-Item $StageDir -Recurse -Force
}
New-Item -ItemType Directory -Force -Path $StageDir | Out-Null

# ファイルをコピー
foreach ($File in $Files) {
    $Source = Join-Path $Root $File

    if (Test-Path $Source) {
        Copy-Item $Source -Destination $StageDir -Recurse
    }
}

# ZIPを作成
if (Test-Path $ZipPath) {
    Remove-Item $ZipPath -Force
}

Compress-Archive -Path "$StageDir/*" -DestinationPath $ZipPath

# 一時ファイルを削除
Remove-Item $StageDir -Recurse -Force

Write-Host "Build completed: $ZipPath"
