# Disclosure: AI-generated then modified
param(
    [ValidateSet("chip2mb", "chip512kb")]
    [string]$Variant = "chip512kb"
)

$ErrorActionPreference = "Stop"

$root = Split-Path $PSScriptRoot -Parent
$destination = Join-Path $root "asset"
$commonSource = Join-Path $root "Resource\Common"
$variantSource = Join-Path $root "Resource\$Variant"

try {
    # Clear the generated asset folder so files from the other variant don't remain.
    if (Test-Path $destination) {
        Remove-Item $destination -Recurse -Force
    }
    New-Item $destination -ItemType Directory -Force | Out-Null

    Write-Host "Common files:"
    Get-ChildItem $commonSource -File -Recurse | ForEach-Object {
        Write-Host "  $($_.FullName.Substring($commonSource.Length).TrimStart('\', '/'))"
    }
    Copy-Item (Join-Path $commonSource "*") $destination -Recurse -Force

    Write-Host "Files from ${Variant}:"
    Get-ChildItem $variantSource -File -Recurse | ForEach-Object {
        Write-Host "  $($_.FullName.Substring($variantSource.Length).TrimStart('\', '/'))"
    }
    Copy-Item (Join-Path $variantSource "*") $destination -Recurse -Force
}
catch {
    Write-Error $_
    exit 1
}