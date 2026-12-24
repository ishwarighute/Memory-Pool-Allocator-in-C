@echo off

echo =================================
echo      MULTI-FILE C PROJECT
echo =================================

echo.
echo Building Normal Version...
mingw32-make

if errorlevel 1 goto error

echo.
echo Building Debug Version...
mingw32-make debug

if errorlevel 1 goto error

echo.
echo Building Release Version...
mingw32-make release

if errorlevel 1 goto error

echo.
echo =================================
echo       BUILD SUCCESSFUL!
echo =================================

pause
exit /b 0

:error
echo.
echo BUILD FAILED!
pause
exit /b 1