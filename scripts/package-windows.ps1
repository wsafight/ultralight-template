# Windows packaging script

param(
    [string]$Version = "1.0.0"
)

$ErrorActionPreference = "Stop"

$APP_NAME = "UltralightApp"
$BUILD_DIR = "build/Release"
$PACKAGE_DIR = "package"

Write-Host "Packaging $APP_NAME for Windows..."

# Create package directory
$packagePath = "$PACKAGE_DIR/$APP_NAME-windows-x64"
New-Item -ItemType Directory -Force -Path $packagePath | Out-Null

# Copy executable
Copy-Item "$BUILD_DIR/$APP_NAME.exe" "$packagePath/"

# Copy assets
Copy-Item -Recurse "assets" "$packagePath/"

# Copy DLLs
Get-ChildItem "$BUILD_DIR/*.dll" -ErrorAction SilentlyContinue | Copy-Item -Destination "$packagePath/"

# Copy Ultralight DLLs from SDK
if (Test-Path "SDK/bin") {
    Get-ChildItem "SDK/bin/*.dll" -ErrorAction SilentlyContinue | Copy-Item -Destination "$packagePath/"
}

# Create batch file to run the app
$batchContent = @"
@echo off
cd /d "%~dp0"
start UltralightApp.exe
"@
Set-Content -Path "$packagePath/run.bat" -Value $batchContent

# Create zip archive
$zipPath = "$PACKAGE_DIR/$APP_NAME-windows-x64-$Version.zip"
if (Test-Path $zipPath) {
    Remove-Item $zipPath
}

Compress-Archive -Path $packagePath -DestinationPath $zipPath

Write-Host "Package created: $zipPath"
