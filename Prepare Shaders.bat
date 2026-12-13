@echo off
rem Compiles the game's shaders ahead of time (tools\shader_aot.py, as OpenSmash.exe's Prepare Shaders does),
rem then draws them once through the graphics driver so that its cache is warm. Run once per game version
rem and after a graphics driver update. Extra arguments go to shader_aot.py (--priority low|medium|high, --rewarm).
setlocal
cd /d "%~dp0"
call tools\find_python.bat
if errorlevel 1 goto failed
if not exist "build\ssbu.exe" (
    echo The game isn't built here yet: run Build NeoSmash.bat first.
    goto failed
)
%PY% -u tools\shader_aot.py %*
set "SSBU_PREPARE_RESULT=%ERRORLEVEL%"
goto finish
:failed
set "SSBU_PREPARE_RESULT=1"
:finish
if not "%SSBU_PREPARE_RESULT%"=="0" echo ERROR: Shader preparation failed. Read the message above before retrying.
echo.
if not defined SSBU_NO_PAUSE pause
exit /b %SSBU_PREPARE_RESULT%
