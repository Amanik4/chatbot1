# Comprehensive cleanup script for Android Chatbot project
# This script removes all build artifacts and cache files

Write-Host "Cleaning Android Chatbot project..."
Write-Host "Removing build directories..."
Remove-Item -Recurse -Force app\build -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force .gradle -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force app\.gradle -ErrorAction SilentlyContinue

Write-Host "Cleaning mipmap directories..."
Get-ChildItem -Path "app\src\main\res\mipmap-*" -Include *.txt -Recurse | Remove-Item -ErrorAction SilentlyContinue

Write-Host "Cleaning complete!"
Write-Host "You can now rebuild the project."