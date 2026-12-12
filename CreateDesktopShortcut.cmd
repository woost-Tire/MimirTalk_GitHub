@echo off
chcp 65001 >nul
echo Creating MimirTalk desktop shortcut...
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0CreateDesktopShortcut.ps1"
echo.
pause
