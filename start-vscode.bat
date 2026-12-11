@echo off
rem Launch portable VS Code with the portable toolchain on PATH.
rem Drag a folder onto this file to open that folder instead of workspace\.
call "%~dp0env.bat"

if exist "%VSCODE_HOME%\Code.exe" goto :launch
echo [ERROR] Code.exe not found in "%VSCODE_HOME%"
pause
exit /b 1

:launch
if "%~1"=="" goto :default
start "" "%VSCODE_HOME%\Code.exe" %*
exit /b 0

:default
start "" "%VSCODE_HOME%\Code.exe" "%PORTABLE_ROOT%\workspace"
exit /b 0
