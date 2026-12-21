@echo off
rem Uploads the support and privacy site to GitHub Pages (net4mind.github.io). Log: push_log.txt
cd /d "%~dp0"
set LOG=%~dp0push_log.txt
echo Push started %date% %time% > "%LOG%"
set GIT=git
where git >nul 2>&1
if errorlevel 1 set GIT="C:\Program Files\Git\cmd\git.exe"
if not exist ".git" (
  %GIT% init -b main >> "%LOG%" 2>&1
  %GIT% remote add origin https://github.com/net4mind/net4mind.github.io.git >> "%LOG%" 2>&1
)
%GIT% add -A >> "%LOG%" 2>&1
%GIT% diff --cached --name-only > "%TEMP%\ss_staged.txt"
findstr /i /r "keystore \.jks \.p8 \.p12 export_credentials keys/" "%TEMP%\ss_staged.txt" >nul
if not errorlevel 1 (
  echo KEY FILE STAGED - ABORTED >> "%LOG%"
  exit /b 1
)
type "%TEMP%\ss_staged.txt" >> "%LOG%"
%GIT% commit -m "Stepping Stones support and privacy page" >> "%LOG%" 2>&1
%GIT% push -u origin main >> "%LOG%" 2>&1
if errorlevel 1 (
  echo PUSH FAILED >> "%LOG%"
  exit /b 1
)
echo PUSH OK >> "%LOG%"
