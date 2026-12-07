# Release web build for Mimi Learning World (same flags as Mimi Kids Clothes).
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$env:PATH = 'C:\src\flutter\bin;' + $env:PATH

$chromeUi = Join-Path $PSScriptRoot 'assets\clothes\images\ui'
if (-not (Test-Path $chromeUi)) {
    Write-Host 'Play chrome missing — syncing from mimi-kids-clothes...'
    python tool/sync_play_chrome.py
    if ($LASTEXITCODE -ne 0) {
        Write-Error 'sync_play_chrome.py failed. Put mimi-kids-clothes on your Desktop.'
    }
}

flutter pub get
flutter build web --release --no-wasm-dry-run

if (-not (Test-Path 'build\web\main.dart.js')) {
    Write-Error 'build\web\main.dart.js missing — build failed.'
}

Write-Host ''
Write-Host 'OK: build\web'
Write-Host 'Serve: flutter run -d web-server --release --web-port=7357'