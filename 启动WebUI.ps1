# MimirTalk WebUI 启动器（PowerShell 入口：转发到同目录的 启动WebUI.cmd）
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$Batch = Join-Path $Root '启动WebUI.cmd'
if (-not (Test-Path -LiteralPath $Batch)) {
    Write-Host '[错误] 未找到 启动WebUI.cmd，请确认文件完整。' -ForegroundColor Red
    Read-Host '按回车键关闭窗口'
    exit 1
}
if ($args.Count -ge 1) { & $Batch $args[0] } else { & $Batch }
