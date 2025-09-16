# Android Chatbot with Google AI Integration

**NOTE**: This project has been updated to use Google AI instead of OpenAI. The instructions below have been updated accordingly.

## Setting up your Google AI API Key

To use this chatbot application, you need to obtain an API key from Google AI and add it to the project.

### Steps to set up your API key:

1. **Get your API key**:
   - Go to https://aistudio.google.com/apikey
   - Sign in to your Google account (or create one if you don't have one)
   - Click "Create API key"
   - Copy the generated API key

2. **Add the API key to your project**:
   - Open the `local.properties` file in your project root directory
   - Replace `AIzaSyDbT4m6kURWM4F6C0MQLctfGWCFNozvKLE` with your actual API key
   - Save the file

   Example:
   ```
   GOOGLE_AI_API_KEY=AIzaSyDbT4m6kURWM4F6C0MQLctfGWCFNozvKLE
   ```

3. **Rebuild the project**:
   - Clean and rebuild your project in Android Studio
   - The API key will be automatically included in the BuildConfig

### Important Security Notes:

- Never commit your `local.properties` file to version control
- The `local.properties` file is already included in `.gitignore` to prevent accidental commits
- Keep your API key secure and don't share it with others
- Google AI charges for API usage, so monitor your usage in the Google AI dashboard

### Troubleshooting:

If you encounter issues:
1. Make sure your API key is correct and hasn't expired
2. Check that you have internet connectivity
3. Verify that your Google AI account has credits or is within the free tier limits
4. Check the Android logs for any error messages from the GoogleAiService

### API Information:

This chatbot uses the Google Gemini 2.0 Flash model through the Google AI API:
- Model: gemini-2.0-flash
- API Endpoint: https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent