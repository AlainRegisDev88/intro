# PowerShell script to install Git on Windows
$ErrorActionPreference = "Stop"

Write-Host "Installing Git for Windows..."

# Try using Windows Package Manager (winget)
if (Get-Command winget -ErrorAction SilentlyContinue) {
    Write-Host "Found winget, installing Git..."
    winget install Git.Git --silent
    Write-Host "Git installation complete!"
    exit 0
}

# Fallback to Chocolatey
if (Get-Command choco -ErrorAction SilentlyContinue) {
    Write-Host "Found Chocolatey, installing Git..."
    choco install git -y
    Write-Host "Git installation complete!"
    exit 0
}

# If neither is available, download from git-scm.com
Write-Host "Downloading Git installer from git-scm.com..."
$installerUrl = "https://github.com/git-for-windows/git/releases/download/v2.46.0.windows.1/Git-2.46.0-64-bit.exe"
$installerPath = "$env:TEMP\Git-Installer.exe"

(New-Object System.Net.WebClient).DownloadFile($installerUrl, $installerPath)

Write-Host "Running Git installer..."
& $installerPath /SILENT /COMPONENTS="icons,ext\reg\shellhere,assoc,assoc_sh"

Write-Host "Git installation complete!"
