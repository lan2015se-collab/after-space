$ErrorActionPreference = "Stop"

param(
  [string]$Version
)

if (-not $Version) {
  $package = Get-Content (Join-Path $PSScriptRoot "..\package.json") | ConvertFrom-Json
  $Version = $package.version
}

$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

Write-Host "Releasing AFTER SPACE $Version"

npm run android:release
npm run build

$tag = "v$Version"
$installer = Join-Path $root "dist\AFTER SPACE Setup $Version.exe"
$stableInstaller = Join-Path $root "dist\AFTER.SPACE.Setup.Latest.exe"
$versionedInstaller = Join-Path $root "dist\AFTER.SPACE.Setup.$Version.exe"
$apk = Join-Path $root "android\app\build\outputs\apk\release\app-release.apk"

if (-not (Test-Path $installer)) { throw "Windows installer not found: $installer" }
if (-not (Test-Path $apk)) { throw "Android release APK not found: $apk" }

Copy-Item $installer $stableInstaller -Force
Copy-Item $installer $versionedInstaller -Force

git add .
git commit -m "Release $Version" 2>$null
if ($LASTEXITCODE -ne 0) {
  Write-Host "No new commit created, continuing."
}

git push origin main
git tag -f $tag
git push origin $tag --force

$releaseExists = $false
gh release view $tag --repo lan2015se-collab/after-space *> $null
if ($LASTEXITCODE -eq 0) { $releaseExists = $true }

$notes = "AFTER SPACE $Version 自動發版，已同步 Windows 安裝程式與 Android APK。"

if (-not $releaseExists) {
  gh release create $tag `
    $apk `
    --repo lan2015se-collab/after-space `
    --title "AFTER SPACE $Version" `
    --notes $notes `
    --draft
}

gh release upload $tag `
  $apk `
  $versionedInstaller `
  $stableInstaller `
  --repo lan2015se-collab/after-space `
  --clobber

gh release edit $tag --repo lan2015se-collab/after-space --draft=false

Write-Host "Release complete: https://github.com/lan2015se-collab/after-space/releases/tag/$tag"
