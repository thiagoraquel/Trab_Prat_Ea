$maudeExe = "C:\Users\thiag\Downloads\maude+strat-20260828-windows\maude.exe"
$logDir = "logs"

if (-not (Test-Path $logDir)) {
  New-Item -ItemType Directory -Path $logDir | Out-Null
}

$invFiles = Get-ChildItem -Filter "inv*.maude" | Sort-Object Name

foreach ($file in $invFiles) {
  $baseName = [System.IO.Path]::GetFileNameWithoutExtension($file.Name)
  $outLog = Join-Path $logDir "$baseName.log"

  $commands = @(
    "load biblioteca.maude ."
    "load $($file.Name) ."
    "quit ."
  ) -join [Environment]::NewLine

  $commands | & $maudeExe -no-banner > $outLog
  Write-Host "Gerado: $outLog"
}