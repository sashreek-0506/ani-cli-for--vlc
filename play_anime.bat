@echo off
title ani-cli - VLC Anime Player
color 0A

REM ================================================
REM  EDIT THESE TO CHANGE WHAT YOU WATCH
REM ================================================
set ANIME=one piece
set EPISODE=405
set QUALITY=best
set SUB_OR_DUB=sub
REM ================================================

echo ================================================
echo   ani-cli - VLC Anime Player
echo   Anime  : %ANIME%
echo   Episode: %EPISODE%
echo   Quality: %QUALITY%
echo ================================================
echo.

REM -----------------------------------------------
REM Find Git Bash
REM -----------------------------------------------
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
echo Please install Git from: https://git-scm.com/download/win
pause
exit /b 1

:bash_found
echo [1/3] Git Bash found!

REM -----------------------------------------------
REM Find VLC - check ALL common locations
REM -----------------------------------------------
set VLC_BASH=
if exist "C:\Program Files\VideoLAN\VLC\vlc.exe" (
    set VLC_BASH=/c/Program Files/VideoLAN/VLC
    goto vlc_found
)
if exist "C:\Program Files (x86)\VideoLAN\VLC\vlc.exe" (
    set VLC_BASH=/c/Program Files (x86)/VideoLAN/VLC
    goto vlc_found
)

echo ERROR: VLC not found!
echo Please install VLC from: https://www.videolan.org/vlc/
pause
exit /b 1

:vlc_found
echo [2/3] VLC found at: %VLC_BASH%

REM -----------------------------------------------
REM Update ani-cli
REM -----------------------------------------------
echo [3/3] Updating ani-cli...
"%BASH%" -c "cd '%~dp0' && git pull 2>&1 | tail -1"
echo.

REM -----------------------------------------------
REM Write a temp bash script to handle spaces in PATH
REM -----------------------------------------------
set TMPSCRIPT=%TEMP%\ani_launcher.sh

(
echo #!/bin/bash
echo export PATH="$PATH:%VLC_BASH%"
echo export ANI_CLI_PLAYER="vlc.exe"
echo SCRIPT_DIR='%~dp0'
echo SCRIPT_DIR="${SCRIPT_DIR//\\//}"
echo SCRIPT_DIR="${SCRIPT_DIR//C:/\/c}"
if "%SUB_OR_DUB%"=="dub" (
echo bash "${SCRIPT_DIR}ani-cli" --vlc -q %QUALITY% -e %EPISODE% --dub "%ANIME%"
) else (
echo bash "${SCRIPT_DIR}ani-cli" --vlc -q %QUALITY% -e %EPISODE% "%ANIME%"
)
) > "%TMPSCRIPT%"

for /f "delims=" %%i in ('"%BASH%" -c "cygpath -u '%TMPSCRIPT%'"') do set TMPSCRIPT_BASH=%%i

echo Launching ani-cli...
echo.
"%BASH%" "%TMPSCRIPT_BASH%"

del "%TMPSCRIPT%" >nul 2>&1

echo.
echo ================================================
echo   Done! Enjoy %ANIME% Episode %EPISODE%!
echo ================================================
pause
exit /b 0
