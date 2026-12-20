function Set-WeztermUserVar([String]$key, [String]$value) {
  $esc = [char]27
  $bel = [char]7
  $encoded = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($value))

  if ([string]::IsNullOrEmpty($env:TMUX)) {
    [Console]::Write("$esc]1337;SetUserVar=$key=$encoded$bel")
  }
  else {
    [Console]::Write("${esc}Ptmux;${esc}${esc}]1337;SetUserVar=$key=$encoded$bel${esc}\")
  }
}

function Set-WorkingDirectory([String]$cwd) {
  $esc = [char]27
  $bel = [char]7
  $hostname = [System.Net.Dns]::GetHostName()
  $cleanCwd = [Uri]::EscapeUriString($cwd)
  $uriPath = if ($cleanCwd.StartsWith('/')) { $cleanCwd } else { "/$cleanCwd" }
  [Console]::Write("${esc}]7;file://${hostname}${uriPath}${bel}")
}

if ($IsLinux -and (Test-Path '/etc/os-release')) {
  $osRelease = @{}
  Get-Content '/etc/os-release' | ForEach-Object {
    if ($_ -match '^([^#=]+)=(.*)$') {
      $osRelease[$matches[1].Trim()] = $matches[2].Trim('"', "'")
    }
  }
  $script:distroId = if ($osRelease['ID']) { $osRelease['ID'] } else { 'linux' }
  $script:distroLike = if ($osRelease['ID_LIKE']) { $osRelease['ID_LIKE'] } else { '' }
}
elseif ($IsMacOS) {
  $script:distroId = 'macos'
  $script:distroLike = 'darwin'
}
else {
  $script:distroId = 'windows'
  $script:distroLike = ''
}

function Set-WeztermData {
  try {
    $cwd = $executionContext.SessionState.Path.CurrentLocation.ProviderPath -replace '\\', '/'

    Set-WeztermUserVar "distro_id" $script:distroId
    Set-WeztermUserVar "distro_like" $script:distroLike
    Set-WeztermUserVar "remote_proc" "pwsh"
    Set-WorkingDirectory $cwd
  } catch {}
}