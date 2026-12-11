@echo off
rem ============================================================
rem  PortableDev - download the toolchain (tools\) from GitHub Release
rem  Needs internet once. Uses Windows 10/11 built-in curl.exe / tar.exe.
rem  Safe to run again: an installed toolchain is skipped,
rem  an interrupted download is resumed.
rem ============================================================
setlocal
set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"

rem ---- release settings: update both when publishing new tools ----
set "TOOLS_TAG=tools-v1"
set "TOOLS_SHA256=24dc23474242ce915bb8b6a943df9dd2ac4759c2dd9a69f1e873f3dfe874c28f"
set "TOOLS_ZIP_NAME=PortableDev-tools.zip"
rem GitHub "owner/repo". Leave empty to detect it from git remote "origin".
set "REPO="

set "CURL=%SystemRoot%\System32\curl.exe"
set "TAR=%SystemRoot%\System32\tar.exe"
set "MARKER=%ROOT%\tools\.installed-%TOOLS_TAG%"
set "ZIP=%ROOT%\cache\%TOOLS_ZIP_NAME%"

if exist "%MARKER%" (
    echo Tools %TOOLS_TAG% are already installed.
    goto :done
)

rem ---------------- find the GitHub repo ----------------
if defined REPO goto :have_repo
for /f "delims=" %%u in ('git -C "%ROOT%" config --get remote.origin.url 2^>nul') do set "REPO=%%u"
if not defined REPO (
    echo [ERROR] Cannot detect the GitHub repo: this folder was not cloned with git.
    echo         Edit setup.bat and set REPO=owner/repo
    goto :fail
)
set "REPO=%REPO:ssh://git@github.com/=%"
set "REPO=%REPO:git@github.com:=%"
set "REPO=%REPO:https://github.com/=%"
set "REPO=%REPO:http://github.com/=%"
if "%REPO:~-1%"=="/" set "REPO=%REPO:~0,-1%"
if /i "%REPO:~-4%"==".git" set "REPO=%REPO:~0,-4%"
:have_repo
set "URL=https://github.com/%REPO%/releases/download/%TOOLS_TAG%/%TOOLS_ZIP_NAME%"

rem ---------------- download ----------------
if not exist "%ROOT%\cache" mkdir "%ROOT%\cache"
if exist "%ZIP%" call :verify && goto :extract
if exist "%ZIP%" del "%ZIP%"

echo Downloading tools (about 660 MB) ...
echo   %URL%
"%CURL%" -L --fail --retry 3 -C - -# -o "%ZIP%.part" "%URL%"
if errorlevel 1 (
    echo.
    echo [ERROR] Download failed. Check the internet connection and run setup.bat again;
    echo         the download will resume where it stopped.
    goto :fail
)
move /y "%ZIP%.part" "%ZIP%" >nul
call :verify
if errorlevel 1 (
    del "%ZIP%"
    echo [ERROR] Checksum mismatch: the file is damaged or the release was updated.
    echo         Run "git pull", then run setup.bat again.
    goto :fail
)

rem ---------------- extract ----------------
:extract
echo Extracting to "%ROOT%\tools" (a few minutes) ...
"%TAR%" -xf "%ZIP%" -C "%ROOT%"
if errorlevel 1 (
    echo [ERROR] Extraction failed. Check free disk space ^(about 2.5 GB^) and
    echo         keep the folder path short, e.g. D:\PortableDev
    goto :fail
)
> "%MARKER%" echo %TOOLS_TAG%
del "%ZIP%"
echo Tools %TOOLS_TAG% installed.

:done
if /i not "%~1"=="--from-launch" pause
exit /b 0

:fail
if /i not "%~1"=="--from-launch" pause
exit /b 1


rem ============================================================
rem  :verify   errorlevel 0 if %ZIP% matches TOOLS_SHA256
rem ============================================================
:verify
echo Verifying checksum ...
set "_H="
for /f "delims=" %%h in ('certutil -hashfile "%ZIP%" SHA256 ^| findstr /v ":"') do if not defined _H set "_H=%%h"
if not defined _H exit /b 1
set "_H=%_H: =%"
if /i "%_H%"=="%TOOLS_SHA256%" exit /b 0
exit /b 1
