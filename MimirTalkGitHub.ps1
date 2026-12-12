# MimirTalk GitHub edition - standalone window launcher
# Starts the bundled Python server on 127.0.0.1:18768 (hidden) and opens a
# Chrome/Edge app window (no address bar, no tabs) - same feel as the talk version.

$ErrorActionPreference = 'Stop'
$Root = $PSScriptRoot
$python = Join-Path $Root 'python-runtime\python.exe'
$appPy  = Join-Path $Root 'mimirtalk_webui\backend\app.py'
$port   = 18768
$url    = "http://127.0.0.1:$port/"

if (-not (Test-Path $python)) { throw "python-runtime not found: $python" }
if (-not (Test-Path $appPy))  { throw "app.py not found: $appPy" }

$chrome = 'C:\Program Files\Google\Chrome\Application\chrome.exe'
if (-not (Test-Path $chrome)) { $chrome = 'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe' }
if (-not (Test-Path $chrome)) { throw 'Neither Chrome nor Edge was found.' }

$profileDir = Join-Path $env:LOCALAPPDATA 'MimirTalkGitHubAppData'

function Test-Port([int]$p) {
  $client = $null
  try {
    $client = New-Object System.Net.Sockets.TcpClient
    $client.Connect('127.0.0.1', $p)
    return $true
  } catch {
    return $false
  } finally {
    if ($client) { $client.Close() }
  }
}

if (-not (Test-Port $port)) {
  Start-Process -FilePath $python -ArgumentList "`"$appPy`" --host 127.0.0.1 --port $port" -WindowStyle Hidden
  $ok = $false
  for ($i = 0; $i -lt 40; $i++) {
    Start-Sleep -Milliseconds 500
    if (Test-Port $port) { $ok = $true; break }
  }
  if (-not $ok) { throw 'MimirTalk server did not start in time.' }
}

Start-Process -FilePath $chrome -ArgumentList "--app=$url", "--user-data-dir=$profileDir", "--no-first-run", "--no-default-browser-check"
