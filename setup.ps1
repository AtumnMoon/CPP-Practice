# Run with: powershell -ExecutionPolicy Bypass -File .\setup.ps1
$ErrorActionPreference = "Stop"

# Install Scoop if missing
if (-not (Get-Command scoop -ErrorAction SilentlyContinue)) {
    Write-Host "Installing Scoop..." -ForegroundColor Cyan
    Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
    Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression

    # Refresh PATH in the current session so 'scoop' works immediately
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path", "User") + ";" +
                [System.Environment]::GetEnvironmentVariable("Path", "Machine")
}

# Add 'extras' bucket if needed
if (-not (scoop bucket list | Select-String "extras")) {
    scoop bucket add extras
}

# Install required toolchain
$core = @("main/git", "main/just")
$python_toolchain = @("main/uv", "main/ty", "main/ruff")
$cpp_toolchain = @("main/cmake", "main/meson", "main/ninja", "main/mingw-mstorsjo-llvm-ucrt", "main/conan")

Write-Host "Installing Core packages..." -ForegroundColor Cyan
scoop install @core

Write-Host "Installing Python toolchain..." -ForegroundColor Cyan
scoop install @python_toolchain

Write-Host "Installing C++ toolchain..." -ForegroundColor Cyan
scoop install @cpp_toolchain

# Refresh PATH again so newly installed tools are immediately usable
$env:Path = [System.Environment]::GetEnvironmentVariable("Path", "User") + ";" +
            [System.Environment]::GetEnvironmentVariable("Path", "Machine")

Write-Host "`nSetup complete! Restart your terminal/editor, then run 'just --list'." -ForegroundColor Green
