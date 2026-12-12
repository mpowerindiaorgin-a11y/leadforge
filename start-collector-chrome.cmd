@echo off
rem Starts a separate Chrome for the LeadForge browser collectors (leadforge.py --collect).
rem It uses its own profile folder, so your everyday Chrome is untouched. The window is placed
rem off-screen, so nothing pops up on your desktop: use the dashboard's Browser page to see it,
rem sign in to Apollo and ContactOut there once (sign-ins are kept), and click or type in it.
rem The dashboard's Browser page starts it through the PC agent. The DevTools port listens on
rem this PC only. For a normal visible window instead, close the collector Chrome and run
rem "start-collector-chrome.cmd show" (or set LEADFORGE_SHOW_CHROME=1 for the PC agent too).
setlocal
set "PROFILE=%LOCALAPPDATA%\LeadForge\collector-chrome"
set "PORT=9222"
if not "%LEADFORGE_CDP_PORT%"=="" set "PORT=%LEADFORGE_CDP_PORT%"
set "PLACE=--window-position=-32000,-32000 --window-size=1366,850"
if /i "%~1"=="show" set "PLACE="
if "%LEADFORGE_SHOW_CHROME%"=="1" set "PLACE="
set "CHROME="
for %%P in ("%ProgramFiles%\Google\Chrome\Application\chrome.exe" "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" "%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe") do (
  if not defined CHROME if exist "%%~P" set "CHROME=%%~P"
)
if not defined CHROME (
  echo Google Chrome was not found. Install it, or edit this file to point at chrome.exe.
  exit /b 1
)
if not exist "%PROFILE%" mkdir "%PROFILE%"
start "" "%CHROME%" --remote-debugging-port=%PORT% --remote-debugging-address=127.0.0.1 --user-data-dir="%PROFILE%" --no-first-run --no-default-browser-check --disable-backgrounding-occluded-windows --disable-renderer-backgrounding %PLACE% "https://app.apollo.io/#/login" "https://contactout.com/login"
if defined PLACE echo Collector Chrome started off-screen, profile %PROFILE%, port %PORT%. Open the dashboard's Browser page to see and use it.
if not defined PLACE echo Collector Chrome started, profile %PROFILE%, port %PORT%. Sign in to Apollo and ContactOut there.
