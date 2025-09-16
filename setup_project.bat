@echo off
echo Initializing Gradle wrapper...
echo This script will help set up the Gradle wrapper for the Android Chatbot project.
echo.

REM Check if Android SDK is available
if not defined ANDROID_HOME (
    echo ERROR: ANDROID_HOME environment variable is not set.
    echo Please set ANDROID_HOME to point to your Android SDK installation.
    echo.
    echo Example: set ANDROID_HOME=C:\Users\YourUsername\AppData\Local\Android\Sdk
    echo.
    pause
    exit /b 1
)

REM Check if Gradle is installed
where gradle >nul 2>&1
if %errorlevel% neq 0 (
    echo WARNING: Gradle is not installed or not in PATH.
    echo You can download it from https://gradle.org/releases/
    echo.
)

echo Android SDK location: %ANDROID_HOME%
echo.

echo Cleaning mipmap directories...
echo Removing any .txt files from mipmap directories...
powershell -Command "Get-ChildItem -Path 'app\src\main\res\mipmap-*' -Include *.txt -Recurse | Remove-Item"
echo Cleanup complete!
echo.

echo Creating gradle wrapper...
echo If this fails, please open the project in Android Studio and let it sync.
echo.

REM Try to create the wrapper
if exist "%ANDROID_HOME%\bin\gradle.bat" (
    call "%ANDROID_HOME%\bin\gradle.bat" wrapper
) else (
    echo Could not find gradle.bat in Android SDK.
    echo Please open the project in Android Studio to initialize the Gradle wrapper.
)

echo.
echo Setup complete!
echo.
echo Next steps:
echo 1. Add your OpenAI API key to local.properties
echo 2. Open the project in Android Studio
echo 3. Let Android Studio sync the project
echo 4. IMPORTANT: Add PNG launcher icons to mipmap directories
echo    - See the "Adding Launcher Icons" section in README.md for detailed instructions
echo 5. Build and run the application
echo.
pause