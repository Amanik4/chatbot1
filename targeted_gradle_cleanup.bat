@echo off
echo ==========================================
echo Android Chatbot - Targeted Gradle Cache Cleanup
echo ==========================================

echo.
echo This script specifically targets known problematic Gradle cache files
echo that commonly cause "file access denied" errors.

echo.
echo 1. Killing all Java processes...
taskkill /f /im java.exe /fi "USERNAME eq %USERNAME%" 2>nul

echo.
echo 2. Killing Gradle processes...
taskkill /f /im gradle.exe 2>nul
taskkill /f /im gradlew.exe 2>nul
taskkill /f /im gradlew.bat 2>nul

echo.
echo 3. Attempting to delete specific problematic Gradle cache files...

set GRADLE_USER_HOME=%USERPROFILE%\.gradle

REM Handle the file mentioned in your error message
set PROBLEMATIC_JAR1=%GRADLE_USER_HOME%\caches\jars-9\o_d6a4bf2bd21f2b0e4f7a2183794d4fb8\external-system-rt.jar
if exist "%PROBLEMATIC_JAR1%" (
    echo    Deleting %PROBLEMATIC_JAR1%
    del /f "%PROBLEMATIC_JAR1%" 2>nul
    if exist "%PROBLEMATIC_JAR1%" (
        echo    Failed to delete %PROBLEMATIC_JAR1% - still locked
    ) else (
        echo    Successfully deleted %PROBLEMATIC_JAR1%
    )
) else (
    echo    %PROBLEMATIC_JAR1% not found - already deleted or never existed
)

REM Handle other commonly problematic files
set PROBLEMATIC_JAR2=%GRADLE_USER_HOME%\caches\jars-9\d77467727026f58fff9fa8689f837709\gradle-tooling-extension-api.jar
if exist "%PROBLEMATIC_JAR2%" (
    echo    Deleting %PROBLEMATIC_JAR2%
    del /f "%PROBLEMATIC_JAR2%" 2>nul
    if exist "%PROBLEMATIC_JAR2%" (
        echo    Failed to delete %PROBLEMATIC_JAR2% - still locked
    ) else (
        echo    Successfully deleted %PROBLEMATIC_JAR2%
    )
) else (
    echo    %PROBLEMATIC_JAR2% not found - already deleted or never existed
)

set PROBLEMATIC_JAR3=%GRADLE_USER_HOME%\caches\jars-9\*\gradle-tooling-extension-impl.jar
for /f "usebackq delims=" %%i in (`dir "%PROBLEMATIC_JAR3%" /s /b 2^>nul`) do (
    echo    Attempting to delete %%i
    del /f "%%i" 2>nul
    if exist "%%i" (
        echo    Failed to delete %%i - still locked
    ) else (
        echo    Successfully deleted %%i
    )
)

echo.
echo 4. Cleaning entire jars-9 cache directory...
if exist "%GRADLE_USER_HOME%\caches\jars-9" (
    echo    Cleaning jars-9 cache
    rmdir /s /q "%GRADLE_USER_HOME%\caches\jars-9" 2>nul
    if exist "%GRADLE_USER_HOME%\caches\jars-9" (
        echo    Failed to delete jars-9 directory - still locked
    ) else (
        echo    Successfully cleaned jars-9 cache
    )
)

echo.
echo 5. Cleaning project build directories...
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
echo Targeted Gradle cache cleanup completed!
echo ==========================================
echo.
echo Please completely close Android Studio.
echo Then try building the project again.
echo.
pause