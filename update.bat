@echo off
title ani-cli Updater
color 0B

echo ================================================
echo   ani-cli Updater
echo   Pulling latest version from GitHub...
echo ================================================
echo.

REM Find Git Bash
set BASH=
if exist "C:\Program Files\Git\bin\bash.exe" (
    set BASH=C:\Program Files\Git\bin\bash.exe
    goto bash_found
)
if exist "C:\Program Files (x86)\Git\bin\bash.exe" (
    set BASH=C:\Program Files (x86)\Git\bin\bash.exe
    goto bash_found
)

echo ERROR: Git Bash not found!
echo Install from: https://git-scm.com/download/win
pause
exit /b 1

:bash_found
echo Git Bash found. Running git pull...
echo.
"%BASH%" -c "cd '%~dp0' && git pull origin master && echo '' && echo Update successful!"
echo.
echo ================================================
echo   ani-cli is now up to date!
echo   Run play_anime.bat to watch anime.
echo ================================================
pause
