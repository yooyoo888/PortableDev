@echo off
rem Open a cmd window with the portable toolchain on PATH.
call "%~dp0env.bat"
title PortableDev Terminal
cd /d "%PORTABLE_ROOT%\workspace"
echo ============================================
echo  PortableDev terminal
echo   g++     : %MINGW_HOME%\bin
echo   python  : %PYTHON_HOME%
echo   code    : %VSCODE_HOME%\bin
echo  Verify tools: ..\launch.bat --check
echo ============================================
cmd /k
