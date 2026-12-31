@echo off
title Freefall Real Brain Server
cd /d "%~dp0engine_src"
set PYTHONPATH=%~dp0engine_src\src
python -m freefall serve --host 127.0.0.1 --port 8765
pause
