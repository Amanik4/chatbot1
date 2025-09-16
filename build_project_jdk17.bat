@echo off
echo ==========================================
echo Android Chatbot - Build Project (JDK 17)
echo ==========================================

echo.
echo 1. Stopping any existing Gradle daemons...
gradlew --stop 2>nul

echo.
echo 2. Cleaning project...
if exist "app\build" rmdir /s /q "app\build" 2>nul
if exist "build" rmdir /s /q "build" 2>nul
if exist ".gradle" rmdir /s /q ".gradle" 2>nul

echo.
echo 3. Building project with JDK 17...
echo    This may take several minutes on the first run as Gradle downloads dependencies.
echo.

gradlew.bat build

if %errorlevel% equ 0 (
    echo.
    echo ==========================================
    echo Build successful!
    echo ==========================================
) else (
    echo.
    echo ==========================================
    echo Build failed!
    echo ==========================================
    echo.
    echo Common solutions:
    echo 1. Make sure Android Studio is closed
    echo 2. Check your internet connection
    echo 3. Try running this script again
    echo 4. If issues persist, try opening in Android Studio
    echo.
)

pause