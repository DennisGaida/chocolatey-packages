$ErrorActionPreference = 'Stop'

Get-Process -Name 'age-plugin-yubikey' -ErrorAction SilentlyContinue | Stop-Process -Force
