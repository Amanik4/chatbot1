@echo off
echo Waiting for system to stabilize...
timeout /t 10 /nobreak >nul

echo Attempting to delete problematic Gradle cache file...
set PROBLEMATIC_JAR=C:\Users\Mhde\.gradle\caches\jars-9\d77467727026f58fff9fa8689f837709\gradle-tooling-extension-api.jar

if exist "%PROBLEMATIC_JAR%" (
    echo Deleting %PROBLEMATIC_JAR%
    del /f "%PROBLEMATIC_JAR%"
    if exist "%PROBLEMATIC_JAR%" (
        echo Failed to delete %PROBLEMATIC_JAR%
    ) else (
        echo Successfully deleted %PROBLEMATIC_JAR%
    )
) else (
    echo %PROBLEMATIC_JAR% not found
)

echo Cleaning Gradle cache directories...
set GRADLE_USER_HOME=%USERPROFILE%\.gradle
if exist "%GRADLE_USER_HOME%\caches\jars-9" (
    echo Cleaning jars-9 cache
    rmdir /s /q "%GRADLE_USER_HOME%\caches\jars-9" 2>nul
)

echo Cleaning project build directories...
if exist "%cd%\app\build" (
    echo Cleaning app\build
    rmdir /s /q "%cd%\app\build" 2>nul
)
if exist "%cd%\build" (
    echo Cleaning build
    rmdir /s /q "%cd%\build" 2>nul
)
if exist "%cd%\.gradle" (
    echo Cleaning .gradle
    rmdir /s /q "%cd%\.gradle" 2>nul
)

echo Cleanup completed.