@echo off
echo ==========================================
echo Android Chatbot - Simple Gradle Cleanup
echo ==========================================

echo.
echo 1. Stopping Gradle daemon...
gradlew --stop 2>nul

echo.
echo 2. Killing all Java processes...
taskkill /f /im java.exe /fi "USERNAME eq %USERNAME%" 2>nul

echo.
echo 3. Killing Gradle processes...
taskkill /f /im gradle.exe 2>nul
taskkill /f /im gradlew.exe 2>nul
taskkill /f /im gradlew.bat 2>nul

echo.
echo 4. Removing specific problematic jar file...
set GRADLE_USER_HOME=%USERPROFILE%\.gradle
set PROBLEMATIC_JAR=%GRADLE_USER_HOME%\caches\jars-9\d77467727026f58fff9fa8689f837709\gradle-tooling-extension-api.jar

if exist "%PROBLEMATIC_JAR%" (
    echo    - Removing %PROBLEMATIC_JAR%
    del /f "%PROBLEMATIC_JAR%" 2>nul
)

echo.
echo 5. Cleaning project build directories...
if exist "app\build" (
    echo    - Removing app\build
    rmdir /s /q "app\build" 2>nul
)
if exist "build" (
    echo    - Removing build
    rmdir /s /q "build" 2>nul
)

echo.
echo 6. Cleaning .gradle directories in project...
if exist ".gradle" (
    echo    - Removing .gradle
    rmdir /s /q ".gradle" 2>nul
)

echo.
echo ==========================================
echo Simple cleanup completed!
echo ==========================================
echo.
echo Please completely close Android Studio before rebuilding the project.
echo Then try building the project again.