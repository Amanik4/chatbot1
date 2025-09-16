@echo off
echo ==========================================
echo Android Chatbot - Post-Reboot Cleanup
echo ==========================================

echo.
echo This script should be run after rebooting your computer to clean up
echo any locked Gradle cache files that were preventing the build.

echo.
echo 1. Attempting to delete problematic Gradle cache file...
set PROBLEMATIC_JAR=C:\Users\Mhde\.gradle\caches\jars-9\d77467727026f58fff9fa8689f837709\gradle-tooling-extension-api.jar

if exist "%PROBLEMATIC_JAR%" (
    echo    Deleting %PROBLEMATIC_JAR%
    del /f "%PROBLEMATIC_JAR%"
    if exist "%PROBLEMATIC_JAR%" (
        echo    Failed to delete %PROBLEMATIC_JAR% - still locked
    ) else (
        echo    Successfully deleted %PROBLEMATIC_JAR%
    )
) else (
    echo    %PROBLEMATIC_JAR% not found - already deleted or never existed
)

echo.
echo 2. Cleaning Gradle cache directories...
set GRADLE_USER_HOME=%USERPROFILE%\.gradle
if exist "%GRADLE_USER_HOME%\caches\jars-9" (
    echo    Cleaning jars-9 cache
    rmdir /s /q "%GRADLE_USER_HOME%\caches\jars-9" 2>nul
    echo    Cleaned jars-9 cache
)

echo.
echo 3. Cleaning project build directories...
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
echo Post-reboot cleanup completed!
echo ==========================================
echo.
echo You can now try to build the project again in Android Studio.
echo.
pause