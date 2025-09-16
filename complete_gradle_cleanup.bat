@echo off
echo ==========================================
echo Android Chatbot - Complete Gradle Cleanup
echo ==========================================

echo.
echo 1. Stopping Gradle daemon...
gradlew --stop 2>nul
timeout /t 3 /nobreak >nul

echo.
echo 2. Killing all Java processes...
taskkill /f /im java.exe /fi "USERNAME eq %USERNAME%" 2>nul
timeout /t 3 /nobreak >nul

echo.
echo 3. Killing Gradle processes...
taskkill /f /im gradle.exe 2>nul
taskkill /f /im gradlew.exe 2>nul
taskkill /f /im gradlew.bat 2>nul
timeout /t 3 /nobreak >nul

echo.
echo 4. Cleaning project build directories...
if exist "app\build" (
    echo    - Removing app\build
    rmdir /s /q "app\build" 2>nul
)
if exist "build" (
    echo    - Removing build
    rmdir /s /q "build" 2>nul

echo.
echo 5. Cleaning Gradle cache...
set GRADLE_USER_HOME=%USERPROFILE%\.gradle
if exist "%GRADLE_USER_HOME%\caches" (
    echo    - Cleaning Gradle cache directories...
    REM Clean specific problematic cache directories
    if exist "%GRADLE_USER_HOME%\caches\jars-9" (
        echo    - Removing jars-9 cache
        rmdir /s /q "%GRADLE_USER_HOME%\caches\jars-9" 2>nul
    )
    if exist "%GRADLE_USER_HOME%\caches\8.0" (
        echo    - Removing 8.0 cache
        rmdir /s /q "%GRADLE_USER_HOME%\caches\8.0" 2>nul
    )
    if exist "%GRADLE_USER_HOME%\caches\8.5" (
        echo    - Removing 8.5 cache
        rmdir /s /q "%GRADLE_USER_HOME%\caches\8.5" 2>nul
    )
    if exist "%GRADLE_USER_HOME%\caches\transforms-3" (
        echo    - Removing transforms-3 cache
        rmdir /s /q "%GRADLE_USER_HOME%\caches\transforms-3" 2>nul
    )
    if exist "%GRADLE_USER_HOME%\caches\journal-1" (
        echo    - Removing journal-1 cache
        rmdir /s /q "%GRADLE_USER_HOME%\caches\journal-1" 2>nul
    )
) else (
    echo    - Gradle cache directory not found
)

echo.
echo 6. Cleaning .gradle directories in project...
if exist ".gradle" (
    echo    - Removing .gradle
    rmdir /s /q ".gradle" 2>nul
)

echo.
echo ==========================================
echo Cleanup completed!
echo ==========================================
echo.
echo Please completely close Android Studio before rebuilding the project.
echo Then try building the project again.
echo.
pause