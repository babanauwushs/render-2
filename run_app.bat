@echo off
cd /d "%~dp0"
start "Ikh Zasag Flask Server" /d "%~dp0" python app.py
timeout /t 3 /nobreak >nul
start "" "http://127.0.0.1:5000/"
