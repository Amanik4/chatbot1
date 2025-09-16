@echo off
echo ==========================================
echo Android Chatbot - Fix JDK Image Issue
echo ==========================================

echo.
echo 1. Stopping Gradle daemon...
gradlew --stop 2>nul

echo.
echo 2. Killing Gradle processes...
taskkill /f /im gradle.exe 2>nul
taskkill /f /im gradlew.exe 2>nul
taskkill /f /im gradlew.bat 2>nul

echo.
echo 3. Cleaning project build directories...
if exist "app\build" (
    echo    - Removing app\build
    rmdir /s /q "app\build" 2>nul
)
if exist "build" (
    echo    - Removing build
    rmdir /s /q "build" 2>nul
)

echo.
echo 4. Cleaning Gradle cache...
set GRADLE_USER_HOME=%USERPROFILE%\.gradle
if exist "%GRADLE_USER_HOME%\caches" (
    echo    - Removing entire Gradle cache
    rmdir /s /q "%GRADLE_USER_HOME%\caches" 2>nul
)

if exist ".gradle" (
    echo    - Removing project .gradle directory
    rmdir /s /q ".gradle" 2>nul
)

echo.
echo 5. Recreating gradle wrapper...
if not exist "gradle\wrapper" mkdir "gradle\wrapper"

echo distributionBase=GRADLE_USER_HOME> "gradle\wrapper\gradle-wrapper.properties"
echo distributionPath=wrapper/dists>> "gradle\wrapper\gradle-wrapper.properties"
echo distributionUrl=https\://services.gradle.org/distributions/gradle-8.2-bin.zip>> "gradle\wrapper\gradle-wrapper.properties"
echo zipStoreBase=GRADLE_USER_HOME>> "gradle\wrapper\gradle-wrapper.properties"
echo zipStorePath=wrapper/dists>> "gradle\wrapper\gradle-wrapper.properties"

echo.
echo 6. Verifying gradle.properties settings...
findstr /C:"android.enableJdkImage=false" "gradle.properties" >nul
if %errorlevel% neq 0 (
    echo android.enableJdkImage=false>> "gradle.properties"
    echo    - Added android.enableJdkImage=false to gradle.properties
) else (
    echo    - android.enableJdkImage=false already present in gradle.properties
)

echo.
echo ==========================================
echo Fix completed!
echo ==========================================
echo.
echo Please completely close Android Studio before rebuilding the project.
echo Then try building the project again.
echo.
pause