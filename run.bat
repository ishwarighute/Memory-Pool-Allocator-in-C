@echo off

echo =================================
echo       RUNNING C PROJECT
echo =================================

if not exist program.exe (
    echo Program not found!
    echo Please build the project first.
    pause
    exit /b 1
)

program.exe

echo.
echo =================================
echo       PROGRAM FINISHED
echo =================================

pause