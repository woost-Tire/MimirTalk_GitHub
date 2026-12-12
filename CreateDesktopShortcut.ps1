# Create a desktop shortcut for MimirTalk (standalone window launcher).
# Run this once after downloading; it points to MimirTalkGitHub.vbs with the bundled icon.

$Root = $PSScriptRoot
$desktop = [Environment]::GetFolderPath('Desktop')
$vbs = Join-Path $Root 'MimirTalkGitHub.vbs'
$ico = Join-Path $Root 'MimirTalk.ico'

if (-not (Test-Path $vbs)) {
  Write-Host "MimirTalkGitHub.vbs not found next to this script." -ForegroundColor Red
  exit 1
}

$lnkPath = Join-Path $desktop 'MimirTalk.lnk'
$wsh = New-Object -ComObject WScript.Shell
$s = $wsh.CreateShortcut($lnkPath)
$s.TargetPath = 'wscript.exe'
$s.Arguments = '"' + $vbs + '"'
$s.WorkingDirectory = $Root
if (Test-Path $ico) { $s.IconLocation = "$ico,0" }
$s.Description = 'MimirTalk'
$s.Save()

Write-Host "Desktop shortcut created:" $lnkPath -ForegroundColor Green
