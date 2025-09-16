@echo off
echo Stopping Gradle daemon...
gradlew --stop 2>nul

echo Cleaning project build directories...
if exist "app\build" rmdir /s /q "app\build" 2>nul
if exist "build" rmdir /s /q "build" 2>nul

echo Cleaning Gradle cache...
set GRADLE_USER_HOME=%USERPROFILE%\.gradle
if exist "%GRADLE_USER_HOME%\caches" (
    echo Attempting to clean Gradle cache...
    REM Try to delete specific cache directories
    if exist "%GRADLE_USER_HOME%\caches\8.0" rmdir /s /q "%GRADLE_USER_HOME%\caches\8.0" 2>nul
    if exist "%GRADLE_USER_HOME%\caches\8.5" rmdir /s /q "%GRADLE_USER_HOME%\caches\8.5" 2>nul
    if exist "%GRADLE_USER_HOME%\caches\transforms-3" rmdir /s /q "%GRADLE_USER_HOME%\caches\transforms-3" 2>nul
    if exist "%GRADLE_USER_HOME%\caches\journal-1" rmdir /s /q "%GRADLE_USER_HOME%\caches\journal-1" 2>nul
    echo Cache cleanup completed with any available files removed.
) else (
    echo Gradle cache directory not found.
)

echo.
echo Gradle cache clean attempt completed!
echo Please restart Android Studio and rebuild the project.
echo If you continue to experience issues, try:
echo 1. Completely closing Android Studio before running this script
echo 2. Updating Android Studio to the latest version
echo 3. Checking your JDK installation
echo 4. Verifying your Android SDK installation