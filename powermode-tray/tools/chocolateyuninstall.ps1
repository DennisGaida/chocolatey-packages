$ErrorActionPreference = 'Stop'

Get-Process -Name 'powermode-tray' -ErrorAction SilentlyContinue | Stop-Process -Force

$shortcutPath = Join-Path $env:ProgramData 'Microsoft\Windows\Start Menu\Programs\Startup\powermode-tray.lnk'
if (Test-Path $shortcutPath) {
  Remove-Item $shortcutPath -Force
}
