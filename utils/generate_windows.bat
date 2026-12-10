@echo off
setlocal

for %%I in ("%~dp0..") do set "ROOT_DIR=%%~fI"
set "PREMAKE=%ROOT_DIR%\vendor\dou_engine\utils\premake5.exe"
set "ACTION=%~1"
if not defined ACTION set "ACTION=vs2026"

pushd "%ROOT_DIR%" || exit /b 1
git submodule update --init --remote -- vendor/dou_engine
if errorlevel 1 goto :failed

if not exist "%PREMAKE%" (
    echo Premake binary not found: "%PREMAKE%" 1>&2
    set "RESULT=1"
    goto :failed
)

"%PREMAKE%" "%ACTION%"
if errorlevel 1 goto :failed

echo.
choice /C YBN /M "Would you like to generate a compile_commands.json file (Y), in build (B), or not (N)?"
if errorlevel 3 goto :done
if errorlevel 2 goto :compile_commands_build
if errorlevel 1 goto :compile_commands

:compile_commands
"%PREMAKE%" ecc
if errorlevel 1 goto :failed
goto :done

:compile_commands_build
"%PREMAKE%" ecc
if errorlevel 1 goto :failed
if not exist build mkdir build
move /Y compile_commands.json build\compile_commands.json >nul
if errorlevel 1 goto :failed

:done
popd
exit /b 0

:failed
if not defined RESULT set "RESULT=%ERRORLEVEL%"
popd
exit /b %RESULT%
