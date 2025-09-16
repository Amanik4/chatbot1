@echo off
echo Generating placeholder launcher icons...

REM Create directories if they don't exist
mkdir "app\src\main\res\mipmap-mdpi" 2>nul
mkdir "app\src\main\res\mipmap-hdpi" 2>nul
mkdir "app\src\main\res\mipmap-xhdpi" 2>nul
mkdir "app\src\main\res\mipmap-xxhdpi" 2>nul
mkdir "app\src\main\res\mipmap-xxxhdpi" 2>nul

REM Copy the existing drawable as a placeholder for all mipmap directories
echo Creating placeholder icons...
copy "app\src\main\res\drawable\ic_launcher_foreground.xml" "app\src\main\res\mipmap-mdpi\ic_launcher.png" >nul 2>&1
copy "app\src\main\res\drawable\ic_launcher_foreground.xml" "app\src\main\res\mipmap-mdpi\ic_launcher_round.png" >nul 2>&1
copy "app\src\main\res\drawable\ic_launcher_foreground.xml" "app\src\main\res\mipmap-hdpi\ic_launcher.png" >nul 2>&1
copy "app\src\main\res\drawable\ic_launcher_foreground.xml" "app\src\main\res\mipmap-hdpi\ic_launcher_round.png" >nul 2>&1
copy "app\src\main\res\drawable\ic_launcher_foreground.xml" "app\src\main\res\mipmap-xhdpi\ic_launcher.png" >nul 2>&1
copy "app\src\main\res\drawable\ic_launcher_foreground.xml" "app\src\main\res\mipmap-xhdpi\ic_launcher_round.png" >nul 2>&1
copy "app\src\main\res\drawable\ic_launcher_foreground.xml" "app\src\main\res\mipmap-xxhdpi\ic_launcher.png" >nul 2>&1
copy "app\src\main\res\drawable\ic_launcher_foreground.xml" "app\src\main\res\mipmap-xxhdpi\ic_launcher_round.png" >nul 2>&1
copy "app\src\main\res\drawable\ic_launcher_foreground.xml" "app\src\main\res\mipmap-xxxhdpi\ic_launcher.png" >nul 2>&1
copy "app\src\main\res\drawable\ic_launcher_foreground.xml" "app\src\main\res\mipmap-xxxhdpi\ic_launcher_round.png" >nul 2>&1

echo Placeholder icons generated. Please replace with actual icons for production use.
echo You can now try to build the project.