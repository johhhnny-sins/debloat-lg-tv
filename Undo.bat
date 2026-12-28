@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0debloat-tv.ps1" -Undo
pause
