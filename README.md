# ZockyTube

A Flutter-based YouTube mobile app that wraps YouTube's mobile website with native authentication and enhanced user experience.

## Features

- ✨ **Native WebView** - Seamless YouTube browsing experience
- 🔐 **Google Sign-In** - Optional authentication with your Google account
- 🎨 **YouTube Dark Theme** - Beautiful dark mode matching YouTube's design
- 📱 **Pull to Refresh** - Refresh content with a simple swipe
- 🔄 **Smart Navigation** - Hardware back button support for web history
- 💾 **Offline Support** - Network connectivity detection
- 🚀 **Splash Screen** - Polished app startup experience

## Getting Started

### Prerequisites

- Flutter SDK (^3.10.4)
- Android Studio / Xcode for mobile development
- Google Cloud Console account (for Google Sign-In)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd youtube
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Google Sign-In** (Required for authentication)

   Follow the platform-specific instructions below:

#### Android Configuration

1. **Create a Firebase project** (or use existing)
   - Go to [Firebase Console](https://console.firebase.google.com/)
   - Create a new project or select existing one
   - Add an Android app to your project

2. **Get SHA-1 fingerprint**
   ```bash
   # For debug build
   cd android
   ./gradlew signingReport
   # Copy the SHA-1 from the 'debug' variant
   ```

3. **Download google-services.json**
   - In Firebase Console, add your SHA-1 to Android app settings
   - Download the `google-services.json` file
   - Place it in `android/app/google-services.json`

4. **Update android/build.gradle**
   ```gradle
   dependencies {
       classpath 'com.google.gms:google-services:4.4.0'
   }
   ```

5. **Update android/app/build.gradle**
   ```gradle
   apply plugin: 'com.google.gms.google-services'
   ```

#### iOS Configuration

1. **Get GoogleService-Info.plist**
   - In Firebase Console, add an iOS app
   - Download the `GoogleService-Info.plist` file
   - Drag it into Xcode project under `Runner/Runner`

2. **Update ios/Runner/Info.plist**
   Add the following inside `<dict>`:
   ```xml
   <key>CFBundleURLTypes</key>
   <array>
       <dict>
           <key>CFBundleTypeRole</key>
           <string>Editor</string>
           <key>CFBundleURLSchemes</key>
           <array>
               <!-- Replace with your REVERSED_CLIENT_ID from GoogleService-Info.plist -->
               <string>com.googleusercontent.apps.YOUR-CLIENT-ID</string>
           </array>
       </dict>
   </array>
   ```

3. **Get REVERSED_CLIENT_ID**
   - Open `GoogleService-Info.plist`
   - Find the `REVERSED_CLIENT_ID` value
   - Use it in the CFBundleURLSchemes above

### Generate Native Splash Screen

```bash
flutter pub run flutter_native_splash:create
```

### Run the App

```bash
# Run on connected device/emulator
flutter run

# Build release APK (Android)
flutter build apk --release

# Build release IPA (iOS)
flutter build ios --release
```

## Usage

### Without Authentication
- Launch the app
- On login screen, tap **"Continue without signing in"**
- Browse YouTube without account features

### With Google Sign-In
- Launch the app
- Tap **"Sign in with Google"**
- Select your Google account
- Browse YouTube with personalized experience
- Access account menu via profile icon in top-right
- Sign out anytime from the account menu

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── config/
│   ├── app_colors.dart         # Color scheme constants
│   └── app_routes.dart         # Navigation routes
├── screens/
│   ├── splash_screen.dart      # Initial loading screen
│   ├── login_screen.dart       # Authentication UI
│   └── youtube_webview.dart    # Main WebView screen
├── services/
│   ├── auth_service.dart       # Google Sign-In logic
│   └── storage_service.dart    # Local storage wrapper
└── utils/
    └── network_checker.dart    # Connectivity monitoring
```

## Dependencies

- **flutter_inappwebview** - WebView implementation
- **google_sign_in** - Google authentication
- **shared_preferences** - Local data storage
- **connectivity_plus** - Network monitoring
- **flutter_spinkit** - Loading animations
- **flutter_native_splash** - Splash screen generation

## Troubleshooting

### Google Sign-In not working

**Problem**: "Sign in failed" error or account picker doesn't appear

**Solutions**:
1. Verify `google-services.json` (Android) or `GoogleService-Info.plist` (iOS) is properly configured
2. Check SHA-1 fingerprint is added to Firebase Console
3. Ensure package name matches Firebase configuration
4. For iOS, verify `REVERSED_CLIENT_ID` is correct in Info.plist
5. Rebuild the app after adding configuration files

### WebView not loading

**Problem**: Blank screen or loading indicator stuck

**Solutions**:
1. Check internet connection
2. Verify `flutter_inappwebview` permissions in AndroidManifest.xml
3. For iOS, check App Transport Security settings in Info.plist

### Splash screen not showing

**Problem**: Default Flutter splash shows instead of custom logo

**Solution**:
```bash
# Regenerate splash screen
flutter pub run flutter_native_splash:create
# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

## Development Notes

- **Testing authentication locally**: Use debug build with debug SHA-1 fingerprint
- **Production builds**: Add release SHA-1 fingerprint to Firebase Console
- **Skip authentication**: App is fully functional without Google Sign-In
- **WebView debugging**: Use `debugPrint()` statements (already implemented)

## License

This project is a Flutter learning/demonstration app. Use at your own discretion.

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Google Sign-In Setup](https://pub.dev/packages/google_sign_in)
- [Firebase Console](https://console.firebase.google.com/)
- [InAppWebView Documentation](https://pub.dev/packages/flutter_inappwebview)
