@echo off
chcp 65001 >nul
cd /d "%~dp0"
set PORT=8765
set SERVER=

if exist gallery.annivpack (
  echo   随附照片库 gallery.annivpack 已就位，打开网页会自己导入。
) else (
  echo   注意：本目录没有 gallery.annivpack，打开后要手动点「导入整库」。
)

where node >nul 2>nul && set SERVER=node server.js
if not defined SERVER ( where python >nul 2>nul && set SERVER=python -m http.server %PORT% )
if not defined SERVER ( echo   没有 node / python，用 Windows 自带服务。 & set SERVER=powershell -NoProfile -ExecutionPolicy Bypass -File server.ps1 )

echo   正在启动本地服务，浏览器紧接着自己打开...
start "纪念日 本地服务（关掉就停止）" /min cmd /c "cd /d "%~dp0" & %SERVER%"
ping -n 4 127.0.0.1 >nul
start "" http://localhost:%PORT%/
