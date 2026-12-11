@echo off
rem ============================================================
rem  PortableDev - one-click launcher
rem    0. first run only: download tools\ (via setup.bat)
rem    1. check g++ / python / VS Code
rem    2. install missing VS Code extensions (needs internet once)
rem    3. launch VS Code (via start-vscode.bat)
rem
rem  Usage:
rem    launch.bat              double-click: check, extensions, VS Code
rem    launch.bat [folder]     drag a folder onto this file to open it
rem    launch.bat --check      full version report + compile test only
rem ============================================================
setlocal
if not defined PORTABLEDEV_READY call "%~dp0env.bat"

set "EXTENSIONS=ms-vscode.cpptools ms-python.python ms-python.debugpy"

if /i "%~1"=="--check" goto :full_check

rem ---------------- 0. first run: download the toolchain ----------------
if exist "%VSCODE_HOME%\Code.exe" goto :quick_check
echo [setup] Toolchain not found, running setup.bat ...
call "%~dp0setup.bat" --from-launch
if not errorlevel 1 goto :quick_check
pause
exit /b 1

:quick_check
rem ---------------- 1. quick tool check ----------------
echo [1/3] Checking tools ...
set "_FAIL="
"%MINGW_HOME%\bin\g++.exe" --version >nul 2>&1
if errorlevel 1 (echo   [X]  g++     "%MINGW_HOME%\bin\g++.exe" & set "_FAIL=1") else echo   [OK] g++
"%PYTHON_HOME%\python.exe" -c "import ssl, sqlite3" >nul 2>&1
if errorlevel 1 (echo   [X]  python  "%PYTHON_HOME%\python.exe" & set "_FAIL=1") else echo   [OK] python
if exist "%VSCODE_HOME%\Code.exe" (echo   [OK] vscode) else (echo   [X]  vscode  "%VSCODE_HOME%\Code.exe" & set "_FAIL=1")
if not defined _FAIL goto :extensions
echo.
echo [ERROR] Toolchain is incomplete. Run setup.bat again,
echo         or "launch.bat --check" for details.
pause
exit /b 1

rem ---------------- 2. VS Code extensions ----------------
:extensions
echo [2/3] Checking VS Code extensions ...
set "_WARN="
set "_EXT_LIST=%TEMP%\portabledev_ext_%RANDOM%.txt"
call code --list-extensions > "%_EXT_LIST%" 2>nul
for %%E in (%EXTENSIONS%) do call :ensure_ext %%E
del "%_EXT_LIST%" >nul 2>&1

rem ---------------- 3. launch ----------------
echo [3/3] Launching VS Code ...
if defined _WARN (
    echo.
    echo [WARN] Some extensions could not be installed. VS Code will start anyway.
    timeout /t 5
)
call "%~dp0start-vscode.bat" %*
exit /b %errorlevel%


rem ============================================================
rem  :ensure_ext <id>   install the extension if it is missing
rem ============================================================
:ensure_ext
findstr /i /x /c:"%~1" "%_EXT_LIST%" >nul 2>&1
if not errorlevel 1 (echo   [OK] %~1& exit /b 0)
echo   [..] installing %~1 ...
call code --install-extension %~1
if errorlevel 1 (
    echo   [!]  failed to install %~1 - check the internet connection
    set "_WARN=1"
) else (
    echo   [OK] %~1 installed
)
exit /b 0


rem ============================================================
rem  :full_check   detailed report (formerly check.bat)
rem ============================================================
:full_check
echo ---- g++ ----
where g++
g++ --version
echo ---- gdb ----
gdb --version | findstr /i "gdb"
echo ---- make ----
mingw32-make --version | findstr /i "make"
echo ---- python ----
where python
python --version
python -m pip --version
echo ---- vscode ----
call code --version
echo ---- extensions ----
call code --list-extensions

echo.
echo ---- compile test ----
set "_T=%TEMP%\portabledev_test_%RANDOM%"
mkdir "%_T%"
> "%_T%\t.cpp" echo #include ^<iostream^>
>>"%_T%\t.cpp" echo int main(){ std::cout ^<^< "g++ OK, __cplusplus=" ^<^< __cplusplus ^<^< std::endl; }
g++ -std=c++20 "%_T%\t.cpp" -o "%_T%\t.exe" && "%_T%\t.exe"
python -c "import sys, ssl, sqlite3; print('python OK', sys.version.split()[0], sys.executable)"
rmdir /s /q "%_T%"

echo.
pause
exit /b 0
