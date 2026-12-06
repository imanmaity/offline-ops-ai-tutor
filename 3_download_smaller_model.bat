@echo off
setlocal
title Offline Operations Management AI Tutor - Smaller model

echo ==============================================================
echo  Download the lighter model (qwen3.5:4b, about 3.3 GB)
echo  Use this if the 9B model is very slow or runs out of memory.
echo ==============================================================
echo.

set "OLLAMA=%LOCALAPPDATA%\Programs\Ollama\ollama.exe"
if exist "%OLLAMA%" goto go
where ollama >nul 2>nul
if errorlevel 1 goto notinstalled
set "OLLAMA=ollama"

:go
"%OLLAMA%" pull qwen3.5:4b
if errorlevel 1 goto failed
echo.
echo Done. In AnythingLLM go to Settings - AI Providers - LLM, pick
echo qwen3.5:4b in the Ollama Model list and click Save changes.
echo.
pause
exit /b 0

:notinstalled
echo Ollama is not installed. Run 1_setup_local_ai.bat first.
echo.
pause
exit /b 1

:failed
echo.
echo The download failed. Make sure Ollama is running and you are
echo online, then run this file again.
echo.
pause
exit /b 1
