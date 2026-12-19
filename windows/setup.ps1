# Windows side of the setup. Run in PowerShell, then follow the README in Ubuntu.
# Safe to rerun.

# WSL limits. Only written when missing: adjust memory to the machine's RAM.
$wslConfig = Join-Path $env:USERPROFILE '.wslconfig'
if (-not (Test-Path $wslConfig)) {
    @'
[wsl2]
memory=20GB
swap=8GB

[experimental]
autoMemoryReclaim=gradual
'@ | Set-Content -Path $wslConfig -Encoding Ascii
    Write-Host "Wrote $wslConfig"
}

wsl --install -d Ubuntu --no-launch

$packages = @(
    'Microsoft.WindowsTerminal'
    'DEVCOM.JetBrainsMonoNerdFont'
    'Docker.DockerDesktop'
)
foreach ($id in $packages) {
    winget install --id $id -e --no-upgrade --accept-source-agreements --accept-package-agreements
}

Write-Host ''
Write-Host 'Restart Windows if asked to, then open Ubuntu and follow the README.'
