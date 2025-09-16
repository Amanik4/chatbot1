@echo off
echo ==========================================
echo Android Chatbot - Specific File Unlocker
echo ==========================================

echo.
echo This script specifically targets the file causing your error:
echo "external-system-rt.jar"
echo.

echo 1. Killing all Java processes...
taskkill /f /im java.exe /fi "USERNAME eq %USERNAME%" 2>nul
echo Done.

echo.
echo 2. Killing Gradle processes...
taskkill /f /im gradle.exe 2>nul
taskkill /f /im gradlew.exe 2>nul
taskkill /f /im gradlew.bat 2>nul
echo Done.

echo.
echo 3. Attempting to delete the specific problematic file...
set PROBLEMATIC_JAR=C:\Users\Mhde\.gradle\caches\jars-9\o_d6a4bf2bd21f2b0e4f7a2183794d4fb8\external-system-rt.jar

if exist "%PROBLEMATIC_JAR%" (
    echo    Found: %PROBLEMATIC_JAR%
    echo    Attempting to delete...
    del /f "%PROBLEMATIC_JAR%" 2>nul
    if exist "%PROBLEMATIC_JAR%" (
        echo    ERROR: Could not delete %PROBLEMATIC_JAR% - still locked
        echo    This file will need to be deleted after a reboot
    ) else (
        echo    SUCCESS: Deleted %PROBLEMATIC_JAR%
    )
) else (
    echo    File not found - already deleted or never existed
)

echo.
echo 4. Cleaning related cache directories...
set GRADLE_USER_HOME=%USERPROFILE%\.gradle

REM Clean the specific cache directory
if exist "%GRADLE_USER_HOME%\caches\jars-9\o_d6a4bf2bd21f2b0e4f7a2183794d4fb8" (
    echo    Cleaning specific cache directory...
    rmdir /s /q "%GRADLE_USER_HOME%\caches\jars-9\o_d6a4bf2bd21f2b0e4f7a2183794d4fb8" 2>nul
    if exist "%GRADLE_USER_HOME%\caches\jars-9\o_d6a4bf2bd21f2b0e4f7a2183794d4fb8" (
        echo    WARNING: Could not fully clean the specific cache directory
    ) else (
        echo    SUCCESS: Cleaned specific cache directory
    )
)

echo.
echo 5. If the file is still locked, please:
echo    - Close Android Studio completely
echo    - Reboot your computer
echo    - Run this script again after reboot
echo.

echo ==========================================
echo Specific file unlocker completed!
echo ==========================================
echo.
echo You can now try to build the project again in Android Studio.
echo If the error persists, reboot your computer and try again.
echo.
pause