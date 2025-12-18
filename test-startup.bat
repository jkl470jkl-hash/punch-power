@echo off
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "startup-punch.ps1"
pause

