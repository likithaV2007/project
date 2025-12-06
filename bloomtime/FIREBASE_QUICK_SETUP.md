# Quick Firebase Setup for BloomTime

## Minimal Setup (Anonymous Auth)

The app currently uses **anonymous authentication** which requires minimal Firebase setup:

### 1. Enable Anonymous Authentication
1. Go to [Firebase Console](https://console.firebase.google.com)
2. Select your project
3. Go to **Authentication** → **Sign-in method**
4. Enable **Anonymous** provider
5. Click **Save**

### 2. Verify google-services.json
Ensure `android/app/google-services.json` exists with your project configuration.

## Current Authentication Flow
- **Anonymous Sign-In**: Creates temporary user session
- **Auto-Login**: Remembers authentication state
- **Local Data**: All period tracking data stays on device
- **Privacy First**: No personal information collected

## Upgrade to Google Sign-In (Optional)
To enable full Google authentication:

1. **Enable Google Provider**:
   - Firebase Console → Authentication → Sign-in method
   - Enable **Google** provider
   - Add support email

2. **Update AuthService**:
   ```dart
   // Replace signInAnonymously() with Google Sign-In flow
   final GoogleSignIn googleSignIn = GoogleSignIn();
   final GoogleSignInAccount? account = await googleSignIn.signIn();
   // ... implement full Google auth
   ```

3. **Add SHA-1 Certificate**:
   ```bash
   cd android && ./gradlew signingReport
   ```
   Add SHA-1 hash to Firebase project settings.

## Testing
- Run app: `flutter run`
- Tap "Sign In" → Creates anonymous user
- Close/reopen app → Auto-login works
- Settings → Sign Out → Clears session

**Anonymous auth is perfect for testing and privacy-focused users!**