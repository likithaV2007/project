# Firebase Setup for Google Authentication

## Required Steps:

1. **Create Firebase Project**
   - Go to https://console.firebase.google.com/
   - Create new project named "BloomTime"

2. **Add Android App**
   - Package name: `com.example.bloomtime1`
   - Download the real `google-services.json`
   - Replace the placeholder file in `android/app/google-services.json`

3. **Enable Authentication**
   - Go to Authentication > Sign-in method
   - Enable Google Sign-In provider
   - Add your app's SHA-1 fingerprint

4. **Get SHA-1 Fingerprint**
   ```bash
   cd android
   ./gradlew signingReport
   ```
   Copy the SHA1 from the debug keystore

5. **Add SHA-1 to Firebase**
   - Project Settings > Your apps > Android app
   - Add the SHA-1 fingerprint

## Current Status:
- ✅ Login screen shows first
- ✅ User must authenticate to proceed
- ⚠️ Need real Firebase configuration
- ⚠️ Need SHA-1 fingerprint added

## Testing:
- Anonymous mode works without Firebase
- Google Sign-In requires proper Firebase setup