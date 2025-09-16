@echo off
echo ==========================================
echo Android Chatbot - Fix File Attributes Tool
echo ==========================================

echo.
echo This script addresses the specific error:
echo "Could not get file details of external-system-rt.jar: could not file attributes (errno 5)"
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
echo 3. Attempting to fix permissions on the problematic file...
set PROBLEMATIC_JAR=C:\Users\Mhde\.gradle\caches\jars-9\o_d6a4bf2bd21f2b0e4f7a2183794d4fb8\external-system-rt.jar

if exist "%PROBLEMATIC_JAR%" (
    echo    Found: %PROBLEMATIC_JAR%
    echo    Taking ownership of the file...
    takeown /f "%PROBLEMATIC_JAR%" 2>nul
    
    echo    Granting full permissions to current user...
    icacls "%PROBLEMATIC_JAR%" /grant %USERNAME%:F 2>nul
    
    echo    Attempting to delete the file...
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
echo 4. Cleaning the entire jars-9 cache directory...
set GRADLE_USER_HOME=%USERPROFILE%\.gradle

if exist "%GRADLE_USER_HOME%\caches\jars-9" (
    echo    Taking ownership of jars-9 directory...
    takeown /f "%GRADLE_USER_HOME%\caches\jars-9" /r /d y 2>nul
    
    echo    Granting full permissions to current user...
    icacls "%GRADLE_USER_HOME%\caches\jars-9" /grant %USERNAME%:F /t 2>nul
    
    echo    Attempting to delete jars-9 directory...
    rmdir /s /q "%GRADLE_USER_HOME%\caches\jars-9" 2>nul
    
    if exist "%GRADLE_USER_HOME%\caches\jars-9" (
        echo    WARNING: Could not fully delete jars-9 directory
    ) else (
        echo    SUCCESS: Deleted jars-9 directory
    )
)

echo.
echo 5. Cleaning project build directories...
if exist "%cd%\app\build" (
    echo    Cleaning app\build
    rmdir /s /q "%cd%\app\build" 2>nul
    echo    Cleaned app\build
)
if exist "%cd%\build" (
    echo    Cleaning build
    rmdir /s /q "%cd%\build" 2>nul
    echo    Cleaned build
)
if exist "%cd%\.gradle" (
    echo    Cleaning .gradle
    rmdir /s /q "%cd%\.gradle" 2>nul
    echo    Cleaned .gradle
)

echo.
echo ==========================================
echo File attributes fix completed!
echo ==========================================
echo.
echo Next steps:
echo 1. Close Android Studio completely
echo 2. Reboot your computer
echo 3. Run this script again after reboot if needed
echo 4. Try building your project in Android Studio
echo.
pause