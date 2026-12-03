@echo off
setlocal
title Ruang Aman - pratinjau lokal
cd /d "%~dp0"

rem Cek apakah server lokal sudah hidup; bila ya, langsung buka browser.
powershell -NoProfile -Command "try { Invoke-WebRequest -UseBasicParsing -TimeoutSec 2 'http://127.0.0.1:8123/index.html' | Out-Null; exit 0 } catch { exit 1 }" >nul 2>&1
if %errorlevel%==0 (
  echo Server lokal sudah berjalan. Membuka browser...
  start "" "http://127.0.0.1:8123/index.html"
  %SystemRoot%\System32\ping.exe -n 4 127.0.0.1 >nul
  exit /b 0
)

set "PY="
where python >nul 2>&1 && python -c "import http.server" >nul 2>&1 && set "PY=python"
if not defined PY ( py -3 -c "import http.server" >nul 2>&1 && set "PY=py -3" )
if not defined PY (
  echo Python 3 tidak ditemukan. Instal dari python.org lalu jalankan berkas ini lagi.
  pause
  exit /b 1
)

echo Menyalakan server lokal Ruang Aman...
start "" /b cmd /c "%SystemRoot%\System32\ping.exe -n 3 127.0.0.1 >nul & start http://127.0.0.1:8123/index.html"
echo.
echo  Server lokal: http://127.0.0.1:8123
echo  JANGAN TUTUP jendela ini selama memakai situs.
echo  Tutup jendela atau tekan Ctrl+C untuk mematikan server.
echo.
%PY% -m http.server 8123 --bind 127.0.0.1
pause
