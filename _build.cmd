@echo off
setlocal

cd /d "%~dp0" || exit /b 1
call _env.cmd || exit /b 1

clang @minimal.response || exit /b 1

clang @advanced.response || exit /b 1

rc.exe /nologo game.rc || exit /b 1
clang @game.response || exit /b 1

endlocal
