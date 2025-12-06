# Firebase Setup Guide for BloomTime

## Prerequisites
1. Google account
2. Firebase project created at https://console.firebase.google.com

## Setup Steps

### 1. Create Firebase Project
1. Go to https://console.firebase.google.com
2. Click "Create a project"
3. Enter project name: "BloomTime" (or your preferred name)
4. Enable Google Analytics (optional)
5. Click "Create project"

### 2. Add Android App
1. In Firebase console, click "Add app" → Android
2. Enter package name: `com.example.bloomtime`
3. Enter app nickname: "BloomTime Android"
4. Download `google-services.json`
5. Place file in `android/app/` directory

### 3. Enable Authentication
1. In Firebase console, go to "Authentication"
2. Click "Get started"
3. Go to "Sign-in method" tab
4. Enable "Google" provider
5. Add your support email
6. Save configuration

### 4. Configure Google Sign-In
1. In Firebase console, go to "Authentication" → "Sign-in method"
2. Click on "Google" provider
3. Note the "Web client ID" - you'll need this
4. Add authorized domains if needed

### 5. Update Configuration Files

#### Android Configuration
The `google-services.json` file should be placed in:
```
android/app/google-services.json
```

#### Web Client ID (if needed)
If you need to specify the web client ID manually, update the GoogleSignIn configuration in `auth_service.dart`:

```dart
final GoogleSignIn _googleSignIn = GoogleSignIn(
  clientId: 'YOUR_WEB_CLIENT_ID_HERE',
);
```

### 6. Test Authentication
1. Run the app: `flutter run`
2. Tap "Sign in with Google"
3. Complete the sign-in flow
4. Verify user appears in Firebase Authentication console

## Troubleshooting

### Common Issues

#### SHA-1 Certificate Hash
If you get authentication errors, you may need to add your SHA-1 certificate hash:

1. Get SHA-1 hash:
   ```bash
   cd android
   ./gradlew signingReport
   ```
2. Copy the SHA-1 hash for the debug variant
3. In Firebase console, go to Project Settings → Your Apps
4. Add the SHA-1 hash to your Android app

#### Package Name Mismatch
Ensure the package name in Firebase matches:
- `android/app/build.gradle.kts`: `applicationId = "com.example.bloomtime"`
- Firebase console Android app configuration

#### Google Services Plugin
Ensure the Google Services plugin is properly configured:
- `android/build.gradle.kts` should have: `id 'com.google.gms.google-services'`
- `android/app/build.gradle.kts` should apply the plugin

### Testing Auto-Login
1. Sign in once with Google
2. Close the app completely
3. Reopen the app
4. Should automatically navigate to home screen without showing auth screen

## Security Notes
- Never commit `google-services.json` to public repositories
- Use environment-specific configurations for production
- Regularly rotate API keys and certificates
- Monitor authentication usage in Firebase console

## Production Deployment
1. Generate release SHA-1 certificate
2. Add release certificate to Firebase project
3. Update package name if different from debug
4. Test authentication flow with release build