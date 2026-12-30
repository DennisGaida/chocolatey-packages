$ErrorActionPreference = 'Stop';

$toolsDir   = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

# package download information
$url64      = 'https://github.com/str4d/age-plugin-yubikey/releases/download/v0.6.0/age-plugin-yubikey-v0.6.0-x86_64-windows.zip'
$checksum64 = '686b80d92aeb83b73bc04b634dce2bcf3c5e41f01b139952f94620b6b297a71a'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
