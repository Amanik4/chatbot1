# Clean mipmap directories PowerShell script
# This script removes any .txt files from the mipmap directories

Write-Host "Cleaning mipmap directories..."
Get-ChildItem -Path "app\src\main\res\mipmap-*" -Include *.txt -Recurse | Remove-Item
Write-Host "Cleanup complete!"