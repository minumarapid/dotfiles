Invoke-Expression (&starship init powershell)

function Invoke-Starship-PreCommand {
  Set-WeztermData
}

Set-PSReadLineOption -AddToHistoryHandler {
  param([string]$command)
  if (-not [string]::IsNullOrWhiteSpace($command)) {
    $cmdName = ($command.Trim() -split '\s+')[0]
    Set-WeztermUserVar "remote_proc" $cmdName
  }
  return $true
}