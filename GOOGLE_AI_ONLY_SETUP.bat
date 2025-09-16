@echo off
echo ==========================================
echo Android Chatbot - Google AI Integration
echo ==========================================

echo.
echo 1. Cleaning project...
if exist "app\build" rmdir /s /q "app\build" 2>nul
if exist "build" rmdir /s /q "build" 2>nul
if exist ".gradle" rmdir /s /q ".gradle" 2>nul

echo.
echo 2. Project is now configured to use Google AI only
echo    - GoogleAiService.kt is the only AI service implementation
echo    - API key is configured in local.properties
echo    - BuildConfig.GOOGLE_AI_API_KEY is used to access the key

echo.
echo 3. To build and run:
echo    - Open the project in Android Studio
echo    - Build and run the application
echo    - The chatbot will use Google's Gemini Pro model

echo.
echo 4. Security reminder:
echo    - Remember to regenerate your API key since it was exposed
echo    - Go to https://aistudio.google.com/apikey to create a new key

echo.
echo Setup complete! The project now uses Google AI exclusively.
pause