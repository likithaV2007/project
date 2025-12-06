# Firebase Setup Instructions

## Required Configuration Files

To enable Google Authentication, you need to add Firebase configuration files:

### Android Configuration
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project or select existing project
3. Add Android app with package name: `com.example.bloomtime1`
4. Download `google-services.json`
5. Place it in: `android/app/google-services.json`

### iOS Configuration (if needed)
1. Add iOS app to your Firebase project
2. Download `GoogleService-Info.plist`
3. Place it in: `ios/Runner/GoogleService-Info.plist`

### Web Configuration (if needed)
1. Add Web app to your Firebase project
2. Copy the config and add to `web/index.html`

## Firebase Services to Enable

1. **Authentication**
   - Enable Google Sign-In provider
   - Add your app's SHA-1 fingerprint for Android

2. **Firestore Database**
   - Create database in production mode
   - Set up security rules

3. **Storage**
   - Enable Firebase Storage
   - Configure security rules for media uploads

## Security Rules Examples

### Firestore Rules
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
      
      match /cycles/{cycleId} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
      
      match /media/{mediaId} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
    }
  }
}
```

### Storage Rules
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /users/{userId}/{allPaths=**} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

## Testing Authentication

After setup, the app will:
1. Show login screen with Google Sign-In button
2. Allow anonymous mode for privacy
3. Navigate to onboarding after successful authentication
4. Store user preferences securely in Firestore

## Troubleshooting

- Ensure SHA-1 fingerprint is added to Firebase project
- Check package name matches exactly
- Verify google-services.json is in correct location
- Enable Google Sign-In in Firebase Authentication providers