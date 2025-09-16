# Android Chatbot - PowerShell File Unlocker
# This script uses PowerShell to forcefully unlock and delete Gradle cache files

Write-Host "==========================================" -ForegroundColor Green
Write-Host "Android Chatbot - PowerShell File Unlocker" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green

Write-Host ""
Write-Host "This script addresses the specific error:" -ForegroundColor Yellow
Write-Host "Could not get file details of external-system-rt.jar: could not file attributes (errno 5)" -ForegroundColor Yellow

# Kill Java processes
Write-Host ""
Write-Host "1. Killing all Java processes..." -ForegroundColor Cyan
Stop-Process -Name "java" -Force -ErrorAction SilentlyContinue

# Kill Gradle processes
Write-Host "2. Killing Gradle processes..." -ForegroundColor Cyan
Stop-Process -Name "gradle" -Force -ErrorAction SilentlyContinue
Stop-Process -Name "gradlew" -Force -ErrorAction SilentlyContinue

# Define the problematic file path
$problematicJar = "C:\Users\Mhde\.gradle\caches\jars-9\o_d6a4bf2bd21f2b0e4f7a2183794d4fb8\external-system-rt.jar"

# Attempt to unlock and delete the specific file
Write-Host "3. Attempting to unlock and delete the problematic file..." -ForegroundColor Cyan
if (Test-Path $problematicJar) {
    Write-Host "    Found: $problematicJar" -ForegroundColor Yellow
    
    try {
        # Try to unlock the file using handle.exe approach
        Write-Host "    Attempting to unlock file..." -ForegroundColor Yellow
        
        # Remove the file
        Remove-Item -Path $problematicJar -Force -ErrorAction Stop
        Write-Host "    SUCCESS: Deleted $problematicJar" -ForegroundColor Green
    }
    catch {
        Write-Host "    ERROR: Could not delete $problematicJar" -ForegroundColor Red
        Write-Host "    Error details: $($_.Exception.Message)" -ForegroundColor Red
        Write-Host "    This file will need to be deleted after a reboot" -ForegroundColor Yellow
    }
} else {
    Write-Host "    File not found - already deleted or never existed" -ForegroundColor Yellow
}

# Clean the entire jars-9 cache directory
$jars9Dir = "C:\Users\Mhde\.gradle\caches\jars-9"
Write-Host "4. Cleaning the entire jars-9 cache directory..." -ForegroundColor Cyan
if (Test-Path $jars9Dir) {
    try {
        Remove-Item -Path $jars9Dir -Recurse -Force -ErrorAction Stop
        Write-Host "    SUCCESS: Deleted $jars9Dir" -ForegroundColor Green
    }
    catch {
        Write-Host "    WARNING: Could not fully delete $jars9Dir" -ForegroundColor Yellow
        Write-Host "    Error details: $($_.Exception.Message)" -ForegroundColor Yellow
    }
}

# Clean project build directories
Write-Host "5. Cleaning project build directories..." -ForegroundColor Cyan
$projectDirs = @("$pwd\app\build", "$pwd\build", "$pwd\.gradle")
foreach ($dir in $projectDirs) {
    if (Test-Path $dir) {
        try {
            Remove-Item -Path $dir -Recurse -Force -ErrorAction Stop
            Write-Host "    Cleaned $dir" -ForegroundColor Green
        }
        catch {
            Write-Host "    WARNING: Could not clean $dir" -ForegroundColor Yellow
        }
    }
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Green
Write-Host "PowerShell file unlocker completed!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Close Android Studio completely" -ForegroundColor Cyan
Write-Host "2. Reboot your computer" -ForegroundColor Cyan
Write-Host "3. Run this script again after reboot if needed" -ForegroundColor Cyan
Write-Host "4. Try building your project in Android Studio" -ForegroundColor Cyan
Write-Host ""

# Pause to keep the window open
Write-Host "Press any key to exit..." -ForegroundColor Gray
$host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")