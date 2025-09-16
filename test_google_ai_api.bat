@echo off
echo ==========================================
echo Google AI API Test Script
echo ==========================================

echo.
echo This script will test your Google AI API key with the gemini-2.0-flash model.
echo.

REM Check if local.properties exists
if not exist "local.properties" (
    echo Error: local.properties file not found!
    echo Please make sure you're running this script from the project root directory.
    pause
    exit /b 1
)

REM Extract the API key from local.properties
for /f "tokens=2 delims==" %%a in ('findstr "GOOGLE_AI_API_KEY" local.properties') do set "API_KEY=%%a"

REM Remove quotes from the API key if present
set API_KEY=%API_KEY:"=%

if "%API_KEY%"=="" (
    echo Error: Could not find GOOGLE_AI_API_KEY in local.properties
    echo Please make sure your API key is properly configured.
    pause
    exit /b 1
)

echo Testing with API key: %API_KEY:~0,10%... (truncated for security)

echo.
echo Sending test request to Google AI...
echo.

REM Use PowerShell to make the API call
powershell -Command "& {
    $headers = @{
        'Content-Type' = 'application/json'
        'X-Goog-Api-Key' = '%API_KEY%'
    }
    
    $body = @{
        contents = @(
            @{
                parts = @(
                    @{
                        text = 'Explain how AI works in a few words'
                    }
                )
            }
        )
    } | ConvertTo-Json -Depth 10
    
    try {
        $response = Invoke-RestMethod -Uri 'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent' -Method POST -Headers $headers -Body $body
        Write-Host 'Success! Response received:'
        Write-Host $response.candidates[0].content.parts[0].text
    } catch {
        Write-Host 'Error occurred:'
        Write-Host $_.Exception.Message
        if ($_.ErrorDetails) {
            Write-Host 'Error details:'
            Write-Host $_.ErrorDetails
        }
    }
}"

echo.
echo Test completed.
echo.
echo Note: This is just a simple test. The actual application uses a more complex
echo implementation with conversation history and other features.
echo.
pause