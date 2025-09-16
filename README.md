# Android Chatbot Application

An Android chatbot application that acts as a supportive, human-like friend using artificial intelligence.

## Features

- Natural, empathetic conversational experience
- Emotional support through AI-powered responses
- Clean, intuitive user interface
- Secure API key management
- Typing indicators and simulated response delays for enhanced user experience

## Prerequisites

- Android Studio
- Android SDK (API level 24 or higher)
- Google AI API key (free tier available)

## Setup Instructions

1. **Clone or Download**: Clone or download this repository to your local machine.
2. **Open in Android Studio**: Import the project into Android Studio.
3. **Add Google AI API Key**: Add your Google AI API key to local.properties:
   ```
   GOOGLE_AI_API_KEY="your_api_key_here"
   ```
   **Note**: The API key value must be enclosed in double quotes in the local.properties file.

## Adding Launcher Icons

This is a critical step to successfully build the application. Android requires actual image files (.png) in the mipmap directories for all supported screen densities.

### Option 1: Using Android Studio's Image Asset Studio (Recommended)

1. In Android Studio, right-click on the `res` folder
2. Select "New" > "Image Asset"
3. In the Image Asset Studio dialog:
   - Select "Launcher Icons (Adaptive and Legacy)"
   - Choose your source asset (you can use a simple icon or text)
   - Set the background color to #2196F3 (or another color of your choice)
   - Click "Next" and then "Finish"

This will automatically generate all the required icons in the appropriate mipmap directories.

### Option 2: Manual Creation

If you prefer to create the icons manually, you need to add PNG files to each mipmap directory:

- `mipmap-mdpi/` - Add `ic_launcher.png` (48x48 pixels) and `ic_launcher_round.png` (48x48 pixels)
- `mipmap-hdpi/` - Add `ic_launcher.png` (72x72 pixels) and `ic_launcher_round.png` (72x72 pixels)
- `mipmap-xhdpi/` - Add `ic_launcher.png` (96x96 pixels) and `ic_launcher_round.png` (96x96 pixels)
- `mipmap-xxhdpi/` - Add `ic_launcher.png` (144x144 pixels) and `ic_launcher_round.png` (144x144 pixels)
- `mipmap-xxxhdpi/` - Add `ic_launcher.png` (192x192 pixels) and `ic_launcher_round.png` (192x192 pixels)

### Current State

The project includes:
- Adaptive icons in `mipmap-anydpi-v26/` (XML files for API 26+ devices)
- Empty mipmap directories for different screen densities
- The base `mipmap/` directory is now empty and will be populated with PNG files

However, for a successful build, you MUST add the actual PNG files to the mipmap directories as described above.

### Quick Test Option

For a quick test build, you can run the `generate_placeholder_icons.bat` script to create temporary icons.

## Build and Run the App

For detailed build instructions, please refer to [BUILD_INSTRUCTIONS.md](BUILD_INSTRUCTIONS.md).

After adding the launcher icons:

1. In Android Studio, go to File > Sync Project with Gradle Files
2. Build and run the application using the "Run" button or the command:
   ```
   ./gradlew installDebug
   ```

## Deployment Requirements

- **Android Device or Emulator**: Required for running the app.
- **Internet Access**: Necessary for making API calls to Google AI.

## Technical Constraints and Limitations

### Performance Requirements
The app aims for a real-time chat experience with minimal latency.

### Security Requirements
The API key must be kept secure and not hardcoded in source files. HTTPS should be used for all API communications.

### Known Issues and Risks
- **API Costs**: Using Google AI may incur charges.
- **Network Dependency**: The app requires a stable internet connection.
- **No Offline Support**: The app does not function offline.

## Enhancements and User Experience

### Enhanced Chatbot Personality
The chatbot is designed with a warm, supportive, humorous, and empathetic personality. It uses a system prompt and a temperature of 0.9 for creative and human-like responses.

### User Experience Improvements
Includes typing indicators, simulated typing delays, and personalized welcome messages to enhance the conversation's natural feel.

## Troubleshooting

For detailed troubleshooting instructions, please refer to [BUILD_INSTRUCTIONS.md](BUILD_INSTRUCTIONS.md) and [ADVANCED_TROUBLESHOOTING.md](ADVANCED_TROUBLESHOOTING.md).

### Gradle Wrapper Issues
If you encounter issues with the Gradle wrapper:
1. Delete the `gradle/wrapper` directory
2. In Android Studio, go to File > Sync Project with Gradle Files
3. Android Studio will automatically regenerate the wrapper files
4. Alternatively, run the `setup_project.bat` script provided
5. If the wrapper files are still missing, try running `gradle wrapper` command in the project directory (requires Gradle to be installed)

### Missing Launcher Icons
If you see errors about missing launcher icons or "The file name must end with .xml or .png":
1. Run the `generate_placeholder_icons.bat` script to create temporary icons for testing
2. Add the required PNG files to each mipmap directory as specified in the "Adding Launcher Icons" section
3. Alternatively, use Android Studio's Image Asset Studio to automatically generate all required icons
4. Make sure no .txt or other non-image files exist in the mipmap directories

### API Key Issues
If you see errors like "cannot find symbol your_api_key_here":
1. Ensure your API key in local.properties is enclosed in double quotes:
   ```
   GOOGLE_AI_API_KEY="your_actual_api_key_here"
   ```
2. Sync the project with Gradle files after making changes to local.properties
3. Clean and rebuild the project

### Gradle Cache Issues (Current Issue)
If you see errors related to "The process cannot access the file because it is being used by another process":
1. Run [process_killer.bat](process_killer.bat) to kill processes and clean cache files
2. If that doesn't work, try running [complete_gradle_cleanup.bat](complete_gradle_cleanup.bat)
3. As a last resort, reboot your computer and then run [improved_post_reboot_cleanup.bat](improved_post_reboot_cleanup.bat)
4. Reopen Android Studio and try building again

### JDK Image Transformation Issues (Current Issue)
If you see errors related to "Failed to transform core-for-system-modules.jar" or "jlink.exe":
1. We've downgraded from SDK 34 to 33 in app/build.gradle
2. We've added `android.enableJdkImage=false` to gradle.properties
3. For more solutions, see [ADVANCED_TROUBLESHOOTING.md](ADVANCED_TROUBLESHOOTING.md)
4. Try running [kill_gradle_and_clean_cache.bat](kill_gradle_and_clean_cache.bat) to stop Gradle processes and clean the cache

### Resource Linking Failed
If you see "Android resource linking failed" errors:
1. Make sure all required mipmap directories exist and contain PNG files
2. Ensure that adaptive icons in `mipmap-anydpi-v26/` are only XML files
3. Check that referenced drawable resources exist (like `ic_launcher_foreground.xml`)
4. Remove any non-image or non-XML files from resource directories
5. The base `mipmap/` directory should either be empty or contain only PNG files

### Comprehensive Cleanup
If you continue to experience build issues:
1. Run the `clean_project.ps1` script to remove all build artifacts and cache files
2. Rebuild the project in Android Studio

## Current Project Status

The project structure is complete with all necessary source files, resources, and configuration files. The main issues preventing successful builds have been addressed:

1. The BuildConfig feature is properly enabled in the Gradle configuration
2. The Android Gradle plugin version has been updated for better compatibility
3. All required launcher icon resources directories are in place
4. The API key is properly configured to be loaded from local.properties
5. Non-permitted files have been removed from resource directories
6. Adaptive icons are properly placed in the `mipmap-anydpi-v26/` directory
7. Java compatibility has been updated from version 8 to 11
8. Deprecated GlobalScope has been replaced with lifecycleScope
9. Placeholder icons can be generated using the provided script

The application is ready to be built and run in Android Studio after:
1. Adding your Google AI API key to local.properties
2. Adding PNG launcher icons to the mipmap directories (critical step)

## Summary

This Android chatbot project integrates Google AI's API to provide a supportive and empathetic conversational experience. It follows a clean architecture pattern with well-defined roles for each component. The setup process is straightforward, requiring basic tools like Android Studio and a Google AI API key. The project also includes enhancements for a better user experience and handles technical constraints like API rate limits effectively.