@echo off
echo Setting up Gradle wrapper...

REM Check if gradlew.bat exists
if exist "gradlew.bat" (
    echo Gradle wrapper scripts already exist.
    echo Trying to regenerate wrapper files...
    REM Try to regenerate wrapper files
    call gradlew.bat --version
    if %errorlevel% neq 0 (
        echo Failed to run gradlew.bat. You may need to set up Gradle manually.
        echo Please install Gradle and run 'gradle wrapper' in the project directory.
    ) else (
        echo Gradle wrapper is working correctly.
    )
) else (
    echo Gradle wrapper scripts not found.
    echo You'll need to set up Gradle manually.
    echo Please install Gradle and run 'gradle wrapper' in the project directory.
)

echo.
echo Next steps:
echo 1. Open the project in Android Studio
echo 2. Let Android Studio sync the project with Gradle files
echo 3. Add your OpenAI API key to local.properties
echo 4. Run generate_placeholder_icons.bat to create temporary launcher icons
echo 5. Build and run the application