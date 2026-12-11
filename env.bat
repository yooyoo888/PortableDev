@echo off
rem ============================================================
rem  PortableDev - environment setup
rem  Sets PATH and variables for the current cmd session only.
rem  Usage: call "%~dp0env.bat"   (or run directly)
rem  Nothing is written to the registry / system environment.
rem ============================================================

set "PORTABLE_ROOT=%~dp0"
if "%PORTABLE_ROOT:~-1%"=="\" set "PORTABLE_ROOT=%PORTABLE_ROOT:~0,-1%"

set "MINGW_HOME=%PORTABLE_ROOT%\tools\mingw64"
set "PYTHON_HOME=%PORTABLE_ROOT%\tools\python"
set "VSCODE_HOME=%PORTABLE_ROOT%\tools\vscode"

rem --- avoid interference from a system-wide Python ---
set "PYTHONHOME="
set "PYTHONPATH="
set "PYTHONNOUSERSITE=1"
set "PYTHONUTF8=1"
set "PIP_CACHE_DIR=%PORTABLE_ROOT%\cache\pip"

rem --- compiler search helpers ---
set "CC=gcc"
set "CXX=g++"

set "PATH=%MINGW_HOME%\bin;%PYTHON_HOME%;%PYTHON_HOME%\Scripts;%VSCODE_HOME%\bin;%PATH%"

set "PORTABLEDEV_READY=1"
