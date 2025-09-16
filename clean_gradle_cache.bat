@echo off
echo Cleaning Gradle cache...

REM Close Android Studio before running this script

REM Clean project build directories
echo Cleaning project build directories...
if exist "app\build" rmdir /s /q "app\build"
if exist "build" rmdir /s /q "build"

REM Clean Gradle cache (requires Android Studio to be closed)
echo Cleaning Gradle cache...
set GRADLE_USER_HOME=%USERPROFILE%\.gradle
if exist "%GRADLE_USER_HOME%\caches" rmdir /s /q "%GRADLE_USER_HOME%\caches"

echo.
echo Gradle cache cleaned successfully!
echo Please restart Android Studio and rebuild the project.
echo If you continue to experience issues, try:
echo 1. Updating Android Studio to the latest version
echo 2. Checking your JDK installation
echo 3. Verifying your Android SDK installation