@echo off
setlocal EnableExtensions
chcp 65001 >nul
title MimirTalk WebUI

set "ROOT=%~dp0"
set "PYTHON="
set "PYARGS="
set "BUNDLED="

if not "%~1"=="" (
  set "PORT=%~1"
) else (
  set "PORT=18768"
)
echo %PORT%| findstr /r "^[0-9][0-9]*$" >nul
if errorlevel 1 (
  call :fail "Invalid port: %PORT%. Use a number such as 8765."
  goto :eof
)

rem 1) 优先使用包内嵌入式 Python 运行时（自带 Pillow，无需任何环境）
if exist "%ROOT%python-runtime\python.exe" (
  set "PYTHON=%ROOT%python-runtime\python.exe"
  set "BUNDLED=1"
)

rem 2) 退回到系统 Python
if not defined PYTHON (
  if exist "%USERPROFILE%\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe" (
    set "PYTHON=%USERPROFILE%\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe"
  ) else (
    where python >nul 2>nul
    if not errorlevel 1 (
      set "PYTHON=python"
    ) else (
      where py >nul 2>nul
      if not errorlevel 1 (
        set "PYTHON=py"
        set "PYARGS=-3"
      )
    )
  )
)
if not defined PYTHON (
  call :fail "Python 3 was not found and the bundled runtime is missing. Re-extract the package, or install Python 3 from https://www.python.org/downloads/."
  goto :eof
)

netstat -ano -p TCP | findstr /r /c:"LISTENING" | findstr /r /c:":%PORT% " >nul
if not errorlevel 1 (
  call :fail "Port %PORT% is already in use. Close the program using it, or run: %~nx0 8766"
  goto :eof
)

if not defined BUNDLED (
  "%PYTHON%" %PYARGS% -c "import PIL" >nul 2>nul
  if errorlevel 1 (
    "%PYTHON%" %PYARGS% -m pip install --disable-pip-version-check --quiet Pillow
    "%PYTHON%" %PYARGS% -c "import PIL" >nul 2>nul
    if errorlevel 1 (
      call :fail "Pillow is missing and automatic installation failed. Run: %PYTHON% %PYARGS% -m pip install Pillow"
      goto :eof
    )
  )
)

echo.
echo   MimirTalk WebUI
echo   URL:   http://127.0.0.1:%PORT%/
echo   Stop:  press Ctrl+C in this window
echo.

start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 2; Start-Process 'http://127.0.0.1:%PORT%/'"
"%PYTHON%" %PYARGS% "%ROOT%mimirtalk_webui\backend\app.py" --host 127.0.0.1 --port %PORT%
set "RC=%ERRORLEVEL%"

if not "%RC%"=="0" (
  call :fail "The server exited with code %RC%."
) else (
  echo.
  echo [OK] Server stopped.
)
goto :eof

:fail
echo.
echo [ERROR] %~1
echo.
echo To start with a different port: %~nx0 8766
echo.
pause
exit /b 1
