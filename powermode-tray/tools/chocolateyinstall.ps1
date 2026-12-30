$ErrorActionPreference = 'Stop';

$toolsDir   = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

# package download information
$url64      = 'https://github.com/simosako/powermode-tray/releases/download/v0.3.15/powermode-tray-v0.3.15-windows-x86_64.zip'
$checksum64 = '18a24ac61e6d76f5a5723bf91a32a59d0f4c1631785efff02070230530590bf6'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs

$pp = Get-PackageParameters
$startupDir   = Join-Path $env:ProgramData 'Microsoft\Windows\Start Menu\Programs\Startup'
$shortcutPath = Join-Path $startupDir 'powermode-tray.lnk'

if ($pp.ContainsKey('AutoStart')) {
  Write-Host "Creating auto-start shortcut: $shortcutPath"
  Install-ChocolateyShortcut -ShortcutFilePath $shortcutPath -TargetPath (Join-Path $toolsDir 'powermode-tray.exe') -WorkingDirectory $toolsDir
}
elseif (Test-Path $shortcutPath) {
  # no /AutoStart on this run (e.g. upgrade): remove the stale shortcut so it matches the requested state
  Remove-Item $shortcutPath -Force
}
