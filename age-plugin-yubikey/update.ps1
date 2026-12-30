Import-Module au
$releases_url = "https://api.github.com/repos/str4d/age-plugin-yubikey/releases/latest"

function global:au_SearchReplace {
  @{
    'tools\chocolateyInstall.ps1' = @{
      "(^[$]url64\s*=\s*)('.*')"              = "`$1'$($Latest.URL64)'"
      "(?i)(^\s*[$]?checksum64\s*=\s*)('.*')" = "`$1'$($Latest.Checksum64)'"
    }
   }
}

function global:au_GetLatest {
  $release = Invoke-RestMethod -Uri $releases_url

  $asset = $release.assets | Where-Object -Property name -like 'age-plugin-yubikey-*-x86_64-windows.zip' | Select-Object -First 1
  if (-not $asset) {
    throw "Could not find an x86_64-windows.zip asset in the latest release ($($release.tag_name))"
  }

  # GitHub exposes the sha256 of each release asset as "sha256:<hash>"
  $checksum64 = $asset.digest -replace '^sha256:'
  if ($checksum64 -notmatch '^[0-9a-fA-F]{64}$') {
    throw "Could not determine SHA256 checksum for $($asset.name)"
  }

  $version_number = $release.tag_name -replace '^v'

  $Latest = @{ URL64 = $asset.browser_download_url; Version = $version_number; Checksum64 = $checksum64 }
  return $Latest
}

Update-Package -ChecksumFor none
