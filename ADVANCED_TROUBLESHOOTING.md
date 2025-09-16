# Android Chatbot App - Advanced Troubleshooting Guide

This document provides solutions for common and advanced issues that may occur when building the Android chatbot application.

## Gradle Cache File Lock Issues (Current Issue)

The error you're seeing indicates that Gradle cache files are locked by another process. Here are several solutions to try:

### Solution 1: Run Comprehensive Process Killer Script
Run the [process_killer.bat](process_killer.bat) script which will:
1. Kill all Java processes
2. Kill any Gradle processes
3. Delete problematic Gradle cache files
4. Clean Gradle cache directories
5. Clean project build directories

### Solution 2: Run Specific File Unlocker
For the specific error you're encountering with "external-system-rt.jar":
1. Run the [specific_file_unlocker.bat](specific_file_unlocker.bat) script
2. This script specifically targets the file mentioned in your error message

### Solution 3: Run PowerShell File Unlocker
For more advanced file unlocking capabilities:
1. Right-click on [unlock_gradle_files.ps1](unlock_gradle_files.ps1) and select "Run with PowerShell"
2. This PowerShell script uses more advanced techniques to unlock and delete files

### Solution 4: Fix File Attributes (Errno 5)
If you're getting "could not file attributes (errno 5)" errors:
1. Run the [resolve_errno5.bat](resolve_errno5.bat) script
2. This script specifically addresses error code 5 (Access Denied) issues
3. It takes ownership of files and fixes permissions

### Solution 5: Reboot and Run Improved Post-Reboot Cleanup
1. Completely close Android Studio
2. Reboot your computer
3. After reboot, run [improved_post_reboot_cleanup.bat](improved_post_reboot_cleanup.bat) to clean up any remaining locked files
4. Reopen Android Studio and try building again

### Solution 6: Complete Gradle Cleanup
Run the [complete_gradle_cleanup.bat](complete_gradle_cleanup.bat) script which will:
1. Stop all Gradle processes
2. Kill any remaining Gradle-related processes
3. Clean project build directories
4. Remove Gradle cache files
5. Clean .gradle directories in the project

### Solution 7: Targeted Cache Cleanup
If you're specifically encountering issues with files like "external-system-rt.jar" or "gradle-tooling-extension-api.jar":
1. Run the [targeted_gradle_cleanup.bat](targeted_gradle_cleanup.bat) script
2. This script specifically targets known problematic files in the Gradle cache

### Solution 8: Manual Process Termination
If scripts aren't working:
1. Open Task Manager (Ctrl+Shift+Esc)
2. Look for any java.exe or gradle.exe processes
3. End all such processes
4. Try deleting the problematic files manually
5. If files are still locked, reboot your computer

### Solution 9: Downgrade compileSdk Version
We've already downgraded compileSdk and targetSdk from 34 to 33 in app/build.gradle to use a more stable version.

### Solution 10: Disable JDK Image Transformation
We've already added this to gradle.properties:
```
android.enableJdkImage=false
```

### Solution 11: Update Android Studio
Make sure you're using the latest version of Android Studio:
1. Go to Help > Check for Updates
2. Install any available updates
3. Restart Android Studio

### Solution 12: Use a Different JDK
If you have multiple JDKs installed:
1. Go to File > Settings > Build, Execution, Deployment > Build Tools > Gradle
2. Under "Gradle JVM", select a different JDK version (11 or 17 recommended)
3. Sync the project with Gradle files

## Other Common Issues

### Gradle Sync Issues
If you encounter Gradle sync issues:
1. Go to File > Invalidate Caches and Restart
2. Delete the .gradle folder in your project directory
3. Try syncing again

### Missing Classes or Resources
If you see errors about missing classes or resources:
1. Ensure all required SDK components are installed through the SDK Manager
2. Check that the Android SDK path is correctly set in local.properties
3. Clean and rebuild the project

### Network Issues with OpenAI API
If the chatbot isn't responding:
1. Verify your API key is correct and properly formatted in local.properties
2. Check your internet connection
3. Verify that your API key has the necessary permissions

## Advanced Debugging

### Enable Detailed Logging
To get more detailed error information:
1. Run Gradle with the --info flag:
   ```
   ./gradlew assembleDebug --info
   ```
2. Or use the --debug flag for even more detail:
   ```
   ./gradlew assembleDebug --debug
   ```

### Check Android SDK Installation
Verify your Android SDK installation:
1. Open the SDK Manager in Android Studio
2. Ensure Android 13 (API 33) is installed
3. Check that all necessary tools are installed (Build-Tools, Platform-Tools, etc.)

### Environment Variables
Make sure your environment variables are set correctly:
1. ANDROID_HOME should point to your Android SDK directory
2. JAVA_HOME should point to your JDK directory
3. PATH should include both Android tools and platform-tools directories

## Performance Optimization

### Increase Gradle Memory
If builds are slow or failing due to memory issues:
1. Edit gradle.properties and increase the memory allocation:
   ```
   org.gradle.jvmargs=-Xmx4096m -Dfile.encoding=UTF-8
   ```

### Enable Gradle Parallel Builds
For multi-module projects:
1. Uncomment in gradle.properties:
   ```
   org.gradle.parallel=true
   ```

## Contact for Further Assistance

If you continue to experience issues after trying these solutions:
1. Check the Android Studio logs for more detailed error information
2. Search for the specific error message online
3. Consult the Android Developer documentation
4. Consider reaching out to the Android developer community for assistance