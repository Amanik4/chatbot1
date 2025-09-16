@echo off
echo ==========================================
echo Android Chatbot - Resolve Errno 5 Fix
echo ==========================================

echo.
echo This script specifically addresses:
echo "Could not get file details of external-system-rt.jar: could not file attributes (errno 5)"
echo.

echo 1. Stopping all Gradle daemons...
gradlew --stop 2>nul
echo Done.

echo.
echo 2. Killing all Java processes...
taskkill /f /im java.exe /fi "USERNAME eq %USERNAME%" 2>nul
echo Done.

echo.
echo 3. Killing Gradle processes...
taskkill /f /im gradle.exe 2>nul
taskkill /f /im gradlew.exe 2>nul
taskkill /f /im gradlew.bat 2>nul
echo Done.

echo.
echo 4. Taking ownership and fixing permissions...
set PROBLEMATIC_JAR=C:\Users\Mhde\.gradle\caches\jars-9\o_d6a4bf2bd21f2b0e4f7a2183794d4fb8\external-system-rt.jar

if exist "%PROBLEMATIC_JAR%" (
    echo    Found: %PROBLEMATIC_JAR%
    
    echo    Taking ownership...
    takeown /f "%PROBLEMATIC_JAR%" /a 2>nul
    
    echo    Granting full control to Administrators...
    icacls "%PROBLEMATIC_JAR%" /grant Administrators:F /T 2>nul
    
    echo    Granting full control to current user...
    icacls "%PROBLEMATIC_JAR%" /grant %USERNAME%:F /T 2>nul
    
    echo    Removing the read-only attribute...
    attrib -R "%PROBLEMATIC_JAR%" 2>nul
    
    echo    Attempting to delete the file...
    del /f "%PROBLEMATIC_JAR%" 2>nul
    
    if exist "%PROBLEMATIC_JAR%" (
        echo    ERROR: Could not delete %PROBLEMATIC_JAR%
        echo    Error code 5 (Access Denied) indicates the file is still locked
        echo    This file will need to be deleted after a reboot
    ) else (
        echo    SUCCESS: Deleted %PROBLEMATIC_JAR%
    )
) else (
    echo    File not found - already deleted or never existed
)

echo.
echo 5. Cleaning the entire problematic cache directory...
set PROBLEMATIC_DIR=C:\Users\Mhde\.gradle\caches\jars-9\o_d6a4bf2bd21f2b0e4f7a2183794d4fb8

if exist "%PROBLEMATIC_DIR%" (
    echo    Taking ownership of directory...
    takeown /f "%PROBLEMATIC_DIR%" /r /a 2>nul
    
    echo    Granting full control to Administrators...
    icacls "%PROBLEMATIC_DIR%" /grant Administrators:F /T 2>nul
    
    echo    Granting full control to current user...
    icacls "%PROBLEMATIC_DIR%" /grant %USERNAME%:F /T 2>nul
    
    echo    Attempting to delete directory...
    rmdir /s /q "%PROBLEMATIC_DIR%" 2>nul
    
    if exist "%PROBLEMATIC_DIR%" (
        echo    ERROR: Could not delete %PROBLEMATIC_DIR%
        echo    This directory will need to be deleted after a reboot
    ) else (
        echo    SUCCESS: Deleted %PROBLEMATIC_DIR%
    )
) else (
    echo    Directory not found - already deleted or never existed
)

echo.
echo 6. Cleaning the entire jars-9 cache directory...
set JARS9_DIR=C:\Users\Mhde\.gradle\caches\jars-9

if exist "%JARS9_DIR%" (
    echo    Taking ownership of jars-9 directory...
    takeown /f "%JARS9_DIR%" /r /a 2>nul
    
    echo    Granting full control to Administrators...
    icacls "%JARS9_DIR%" /grant Administrators:F /T 2>nul
    
    echo    Granting full control to current user...
    icacls "%JARS9_DIR%" /grant %USERNAME%:F /T 2>nul
    
    echo    Attempting to delete jars-9 directory...
    rmdir /s /q "%JARS9_DIR%" 2>nul
    
    if exist "%JARS9_DIR%" (
        echo    WARNING: Could not fully delete jars-9 directory
        echo    Some files may still be locked
    ) else (
        echo    SUCCESS: Deleted jars-9 directory
    )
)

echo.
echo 7. Cleaning project build directories...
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
echo Errno 5 fix attempt completed!
echo ==========================================
echo.
echo Understanding the Error:
echo Error code 5 means "Access Denied" which typically occurs when:
echo 1. A process is still using the file (file lock)
echo 2. Insufficient permissions to access the file
echo 3. The file has restrictive attributes
echo.
echo Next steps:
echo 1. Close Android Studio completely
echo 2. Reboot your computer (this is often the only way to release file locks)
echo 3. After reboot, run this script again
echo 4. Try building your project in Android Studio
echo.
pause