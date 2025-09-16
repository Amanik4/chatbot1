@echo off
echo Stopping all Gradle processes...

REM Stop Gradle daemon
echo Stopping Gradle daemon...
gradlew --stop 2>nul
timeout /t 5 /nobreak >nul

REM Kill any remaining Gradle processes
echo Killing remaining Gradle processes...
taskkill /f /im java.exe /fi "USERNAME eq %USERNAME%" 2>nul
taskkill /f /im gradle.exe 2>nul
taskkill /f /im gradlew.exe 2>nul
timeout /t 5 /nobreak >nul

echo Cleaning Gradle cache...
set GRADLE_USER_HOME=%USERPROFILE%\.gradle

REM Clean project build directories
if exist "app\build" rmdir /s /q "app\build" 2>nul
if exist "build" rmdir /s /q "build" 2>nul

REM Clean Gradle cache directories
if exist "%GRADLE_USER_HOME%\caches" (
    echo Cleaning Gradle cache directories...
    REM Try to delete specific cache directories that often cause issues
    if exist "%GRADLE_USER_HOME%\caches\jars-9" rmdir /s /q "%GRADLE_USER_HOME%\caches\jars-9" 2>nul
    if exist "%GRADLE_USER_HOME%\caches\8.0" rmdir /s /q "%GRADLE_USER_HOME%\caches\8.0" 2>nul
    if exist "%GRADLE_USER_HOME%\caches\8.5" rmdir /s /q "%GRADLE_USER_HOME%\caches\8.5" 2>nul
    if exist "%GRADLE_USER_HOME%\caches\transforms-3" rmdir /s /q "%GRADLE_USER_HOME%\caches\transforms-3" 2>nul
    if exist "%GRADLE_USER_HOME%\caches\journal-1" rmdir /s /q "%GRADLE_USER_HOME%\caches\journal-1" 2>nul
)

echo.
echo All Gradle processes stopped and cache cleaned!
echo Please completely close Android Studio before rebuilding the project.
echo Then try building the project again.