@echo off
rem Runs health.sh, which is next to this, in the bash that comes with Git for Windows.
setlocal
set "GITDIR="
set "BASH="
for /f "delims=" %%g in ('git --exec-path 2^>nul') do set "GITDIR=%%g"
for %%b in ("%GITDIR%\..\..\..\bin\bash.exe") do if exist "%%~fb" set "BASH=%%~fb"
if not defined BASH (
  echo This needs Git for Windows: https://git-scm.com
  exit /b 1
)
"%BASH%" "%~dpn0.sh" %*
exit /b %errorlevel%
