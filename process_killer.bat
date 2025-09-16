@echo off
echo ==========================================
echo Android Chatbot - Comprehensive Process Killer
echo ==========================================

echo.
echo 1. Killing all Java processes...
taskkill /f /im java.exe /fi "USERNAME eq %USERNAME%" 2>nul

echo.
echo 2. Killing Gradle processes...
taskkill /f /im gradle.exe 2>nul
taskkill /f /im gradlew.exe 2>nul
taskkill /f /im gradlew.bat 2>nul

echo.
echo 3. Attempting to delete problematic Gradle cache files...
set GRADLE_USER_HOME=%USERPROFILE%\.gradle

REM Delete the first problematic file
set PROBLEMATIC_JAR1=%GRADLE_USER_HOME%\caches\jars-9\d77467727026f58fff9fa8689f837709\gradle-tooling-extension-api.jar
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

REM Delete the second problematic file (the one from your error message)
set PROBLEMATIC_JAR2=%GRADLE_USER_HOME%\caches\jars-9\o_d6a4bf2bd21f2b0e4f7a2183794d4fb8\external-system-rt.jar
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

REM Add a third attempt to handle any similar files that might be locked
echo.
echo 4. Attempting to delete any remaining locked .jar files in Gradle cache...
for /f "usebackq delims=" %%i in (`dir "%GRADLE_USER_HOME%\caches\jars-9\*.jar" /s /b 2^>nul`) do (
    echo    Attempting to delete %%i
    del /f "%%i" 2>nul
    if exist "%%i" (
        echo    Failed to delete %%i - still locked
    ) else (
        echo    Successfully deleted %%i
    )
)

echo.
echo 5. Cleaning Gradle cache directories...
if exist "%GRADLE_USER_HOME%\caches\jars-9" (
    echo    Cleaning jars-9 cache
    rmdir /s /q "%GRADLE_USER_HOME%\caches\jars-9" 2>nul
    echo    Cleaned jars-9 cache
)

echo.
echo 6. Cleaning project build directories...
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
echo Comprehensive process killer completed!
echo ==========================================
echo.
echo Please completely close Android Studio.
echo Then try building the project again.
echo.
pause