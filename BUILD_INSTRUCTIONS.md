# Build Instructions for Android Chatbot Application

## Prerequisites

Before building the application, ensure you have:

1. **Android Studio** (latest stable version recommended)
2. **Android SDK** with API level 24 or higher
3. **Google AI API Key** (obtainable from https://aistudio.google.com/apikey)
4. **Internet connection** for Gradle dependencies and API calls

## Build Process

1. **Open the Project**:
   - Launch Android Studio
   - Select "Open an existing Android Studio project"
   - Navigate to the project directory and select it

2. **Sync Gradle**:
   - Wait for Gradle to sync automatically
   - If it doesn't, go to File > Sync Project with Gradle Files

3. **Add Your Google AI API Key**:
   - Open the local.properties file
   - Replace "your_api_key_here" with your actual Google AI API key:
     ```
     GOOGLE_AI_API_KEY="AIzaSyDbT4m6kURWM4F6C0MQLctfGWCFNozvKLE"
     ```

4. **Generate Launcher Icons** (Optional for testing):
   - Run the `generate_placeholder_icons.bat` script
   - Or use Android Studio's Image Asset Studio for production icons

5. **Build the Project**:
   - In Android Studio, select Build > Make Project
   - Or click the "Make Project" button in the toolbar

6. **Run the Application**:
   - Connect an Android device or start an emulator
   - Select Run > Run 'app'
   - Or click the "Run" button in the toolbar

## Troubleshooting

If you encounter any issues:

1. **Gradle Sync Failed**:
   - Go to File > Invalidate Caches and Restart
   - Delete the .gradle folder in your user directory
   - Try syncing again

2. **Build Failed**:
   - Clean the project: Build > Clean Project
   - Rebuild the project: Build > Rebuild Project

3. **Missing Classes or Resources**:
   - Ensure all required SDK components are installed
   - Check that the Android SDK path is correctly set in local.properties

4. **Gradle Cache File Locking Issues**:
   - If you see errors like "The process cannot access the file because it is being used by another process":
     - Run [process_killer.bat](process_killer.bat) to kill processes and clean cache files
     - If that doesn't work, try running [targeted_gradle_cleanup.bat](targeted_gradle_cleanup.bat)
     - As a last resort, reboot your computer and then run [improved_post_reboot_cleanup.bat](improved_post_reboot_cleanup.bat)
     - Reopen Android Studio and try building again

## Next Steps

After successfully building the application:

1. Test the chat functionality with your Google AI API key
2. Replace placeholder launcher icons with proper icons using Image Asset Studio
3. Customize the chatbot's personality by modifying the system prompt in GoogleAiService.kt
4. Enhance the UI/UX as needed for your specific use case