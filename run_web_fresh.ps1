# Clean rebuild + serve Flutter web (release), same flow as Mimi Kids Clothes.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$env:PATH = 'C:\src\flutter\bin;' + $env:PATH
$port = 7357

Write-Host "Close any old tab on port $port before continuing."
Write-Host ''

$chromeUi = Join-Path $PSScriptRoot 'assets\clothes\images\ui'
if (-not (Test-Path $chromeUi)) {
    Write-Host 'Play chrome missing — running tool/sync_play_chrome.py ...'
    python tool/sync_play_chrome.py
    if ($LASTEXITCODE -ne 0) { throw 'Could not sync play chrome from mimi-kids-clothes' }
}

Write-Host 'flutter clean...'
flutter clean
flutter pub get

Write-Host 'flutter build web (release)...'
flutter build web --release --no-wasm-dry-run

$webRoot = Join-Path $PSScriptRoot 'build\web'
$manifest = Join-Path $webRoot 'assets\AssetManifest.bin.json'
if (-not (Test-Path $manifest)) {
    Write-Error "Build failed: $manifest missing."
}

Write-Host ''
Write-Host "Starting release server: http://127.0.0.1:$port"
Write-Host ''

flutter run -d web-server --release --web-hostname=127.0.0.1 --web-port=$port