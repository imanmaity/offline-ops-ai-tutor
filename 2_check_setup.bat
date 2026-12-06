@echo off
setlocal
title Offline Operations Management AI Tutor - Check setup

echo ==============================================================
echo  Setup check
echo ==============================================================
echo.

set "OLLAMA=%LOCALAPPDATA%\Programs\Ollama\ollama.exe"
if exist "%OLLAMA%" goto found
where ollama >nul 2>nul
if errorlevel 1 goto notinstalled
set "OLLAMA=ollama"

:found
echo [1/3] Ollama is installed.    OK
echo.

echo [2/3] Is Ollama running?
curl -s http://127.0.0.1:11434 >nul 2>nul
if errorlevel 1 goto notrunning
echo       Yes, Ollama is running.    OK
echo.

echo [3/3] Models installed on this computer:
echo.
"%OLLAMA%" list
echo.
echo If your model (for example qwen3.5:9b) is listed above, you are
echo ready. If the list is empty, run 1_setup_local_ai.bat again.
echo.
echo In AnythingLLM go to Settings - AI Providers - LLM, choose Ollama,
echo pick the model and click Save changes.
echo.
pause
exit /b 0

:notinstalled
echo [1/3] Ollama is NOT installed.
echo       Run 1_setup_local_ai.bat first.
echo.
pause
exit /b 1

:notrunning
echo       No. Ollama is not running.
echo       Open "Ollama" from the Start menu, wait a few seconds and run
echo       this file again.
echo.
pause
exit /b 1
