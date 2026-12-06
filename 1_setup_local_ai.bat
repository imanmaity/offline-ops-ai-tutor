@echo off
setlocal
title Offline Operations Management AI Tutor - Setup

echo ==============================================================
echo  Offline Operations Management AI Tutor
echo  Step 1: install Ollama and download an AI model
echo ==============================================================
echo.
echo Which model should be downloaded?
echo.
echo   [1] qwen3.5:9b - about 6.6 GB. Best for laptops with an NVIDIA
echo       graphics card that has 8 GB or more of graphics memory.
echo   [2] qwen3.5:4b - about 3.3 GB. Lighter. Use this if you have no
echo       NVIDIA card, or your laptop has 8 GB of RAM or less.
echo.
choice /c 12 /n /m "Type 1 or 2: "
if errorlevel 2 goto small
set "MODEL=qwen3.5:9b"
goto findollama
:small
set "MODEL=qwen3.5:4b"

:findollama
echo.
set "OLLAMA=%LOCALAPPDATA%\Programs\Ollama\ollama.exe"
if exist "%OLLAMA%" goto running
where ollama >nul 2>nul
if errorlevel 1 goto install
set "OLLAMA=ollama"
goto running

:install
echo Ollama was not found. Installing it with winget...
winget install -e --id Ollama.Ollama --accept-package-agreements --accept-source-agreements
set "OLLAMA=%LOCALAPPDATA%\Programs\Ollama\ollama.exe"
if exist "%OLLAMA%" goto running
echo.
echo Could not install Ollama automatically.
echo Please install it from https://ollama.com/download and run this file again.
pause
exit /b 1

:running
echo Checking that Ollama is running...
curl -s http://127.0.0.1:11434 >nul 2>nul
if not errorlevel 1 goto pull
echo Starting Ollama...
if exist "%LOCALAPPDATA%\Programs\Ollama\ollama app.exe" goto startapp
start "" /min "%OLLAMA%" serve
goto waitserver
:startapp
start "" "%LOCALAPPDATA%\Programs\Ollama\ollama app.exe"
:waitserver
timeout /t 8 /nobreak >nul

:pull
echo.
echo Downloading %MODEL% - keep this window open until it says success.
echo If it stops part way, run this file again and it will resume.
echo.
"%OLLAMA%" pull %MODEL%
if errorlevel 1 goto failed

echo.
echo ==============================================================
echo  Done. Models installed on this computer:
echo ==============================================================
"%OLLAMA%" list
echo.
echo NEXT: run 2_check_setup.bat, then install AnythingLLM Desktop
echo from https://anythingllm.com and follow README.md.
echo.
pause
exit /b 0

:failed
echo.
echo The download failed. Check your internet connection, make sure
echo Ollama is running (http://127.0.0.1:11434 should say "Ollama is
echo running" in a browser), then run this file again.
echo See TROUBLESHOOTING.md for more help.
echo.
pause
exit /b 1
