# Firebase Cloud Messaging (FCM) Setup Guide

Complete step-by-step guide for implementing FCM in the Driver App.

---

## Table of Contents
1. [Firebase Project Setup](#1-firebase-project-setup)
2. [Android Configuration](#2-android-configuration)
3. [iOS Configuration](#3-ios-configuration)
4. [Flutter Dependencies](#4-flutter-dependencies)
5. [FCM Implementation](#5-fcm-implementation)
6. [Testing FCM](#6-testing-fcm)
7. [Troubleshooting](#7-troubleshooting)

---

## 1. Firebase Project Setup

### Step 1.1: Create Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click **"Add project"**
3. Enter project name: `driverapp` (or your preferred name)
4. Enable/Disable Google Analytics (optional)
5. Click **"Create project"**

### Step 1.2: Add Android App
1. In Firebase Console, click **Android icon** (⚙️)
2. Enter Android package name: `com.example.driverapp` (match your app's package)
3. Enter App nickname: `Driver App Android`
4. Enter SHA-1 certificate (optional for FCM, required for auth)
5. Click **"Register app"**
6. Download `google-services.json`

### Step 1.3: Add iOS App (if needed)
1. Click **iOS icon** (⚙️)
2. Enter iOS bundle ID: `com.example.driverapp`
3. Enter App nickname: `Driver App iOS`
4. Download `GoogleService-Info.plist`

---

## 2. Android Configuration

### Step 2.1: Add google-services.json
1. Place `google-services.json` in: `android/app/`
2. Verify file location:
   ```
   android/
   └── app/
       └── google-services.json
   ```

### Step 2.2: Update android/build.gradle
```gradle
buildscript {
    dependencies {
        // Add this line
        classpath 'com.google.gms:google-services:4.4.0'
    }
}
```

### Step 2.3: Update android/app/build.gradle
```gradle
// Add at the bottom of the file
apply plugin: 'com.google.gms.google-services'

android {
    defaultConfig {
        minSdkVersion 21  // FCM requires minimum SDK 21
    }
}
```

### Step 2.4: Update AndroidManifest.xml
Add to `android/app/src/main/AndroidManifest.xml`:

```xml
<manifest>
    <application>
        <!-- FCM Default Channel -->
        <meta-data
            android:name="com.google.firebase.messaging.default_notification_channel_id"
            android:value="high_importance_channel" />
        
        <!-- FCM Icon -->
        <meta-data
            android:name="com.google.firebase.messaging.default_notification_icon"
            android:resource="@mipmap/ic_launcher" />
    </application>
</manifest>
```

---

## 3. iOS Configuration

### Step 3.1: Add GoogleService-Info.plist
1. Open Xcode: `ios/Runner.xcworkspace`
2. Drag `GoogleService-Info.plist` into `Runner` folder
3. Ensure "Copy items if needed" is checked
4. Select `Runner` target

### Step 3.2: Enable Push Notifications
1. In Xcode, select `Runner` target
2. Go to **"Signing & Capabilities"**
3. Click **"+ Capability"**
4. Add **"Push Notifications"**
5. Add **"Background Modes"** and check:
   - Remote notifications
   - Background fetch

### Step 3.3: Update AppDelegate.swift
Replace `ios/Runner/AppDelegate.swift`:

```swift
import UIKit
import Flutter
import Firebase

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    FirebaseApp.configure()
    
    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self as UNUserNotificationCenterDelegate
    }
    
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```

---

## 4. Flutter Dependencies

### Step 4.1: Update pubspec.yaml
```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Firebase Core (required)
  firebase_core: ^2.24.2
  
  # Firebase Messaging
  firebase_messaging: ^14.7.9
  
  # Local Notifications (for foreground notifications)
  flutter_local_notifications: ^16.3.0
```

### Step 4.2: Install Dependencies
```bash
flutter pub get
```

---

## 5. FCM Implementation

### Step 5.1: Initialize Firebase in main.dart
```dart
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

// Background message handler (must be top-level function)
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('📩 Background Message: ${message.messageId}');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp();
  
  // Set background message handler
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  
  runApp(MyApp());
}
```

### Step 5.2: Setup FCM Service
Your existing `fcm_service.dart` handles:
- ✅ FCM token generation
- ✅ Permission requests
- ✅ Local notification display
- ✅ Token registration with backend

### Step 5.3: Listen to Messages
Add to your main widget or home screen:

```dart
import 'package:firebase_messaging/firebase_messaging.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FCMService _fcmService = FCMService();

  @override
  void initState() {
    super.initState();
    _setupFCM();
  }

  void _setupFCM() async {
    // Initialize FCM
    await _fcmService.initialize();
    
    // Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('📨 Foreground Message: ${message.notification?.title}');
      _fcmService.showLocalNotification(message);
    });
    
    // Message opened from notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('🔔 Notification Opened: ${message.data}');
      // Navigate to specific screen based on message.data
    });
    
    // Check if app was opened from terminated state
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) {
        print('🚀 App Opened from Notification: ${message.data}');
        // Handle navigation
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Driver App')),
      body: Center(child: Text('FCM Enabled')),
    );
  }
}
```

---

## 6. Testing FCM

### Step 6.1: Get FCM Token
1. Run your app: `flutter run`
2. Check console for: `🔑 FCM TOKEN: <your-token>`
3. Copy the token

### Step 6.2: Send Test Notification (Firebase Console)
1. Go to Firebase Console → **Cloud Messaging**
2. Click **"Send your first message"**
3. Enter notification title and text
4. Click **"Send test message"**
5. Paste your FCM token
6. Click **"Test"**

### Step 6.3: Send Test Notification (cURL)
```bash
curl -X POST https://fcm.googleapis.com/fcm/send \
  -H "Authorization: key=YOUR_SERVER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "to": "YOUR_FCM_TOKEN",
    "notification": {
      "title": "New Ride Request",
      "body": "Pickup at 123 Main St"
    },
    "data": {
      "ride_id": "12345",
      "type": "new_ride"
    }
  }'
```

**Get Server Key:**
- Firebase Console → Project Settings → Cloud Messaging → Server key

### Step 6.4: Test Scenarios
- ✅ **App in Foreground**: Should show local notification
- ✅ **App in Background**: Should show system notification
- ✅ **App Terminated**: Should show system notification
- ✅ **Notification Tap**: Should open app and handle data

---

## 7. Troubleshooting

### Issue: Token is null
**Solution:**
- Check internet connection
- Verify `google-services.json` is in correct location
- Ensure Firebase is initialized before getting token
- Check permissions are granted

### Issue: Notifications not showing
**Solution:**
- Verify notification channel is created (Android)
- Check app notification permissions in device settings
- Ensure `onMessage` listener is set up
- Verify message payload format

### Issue: Background messages not working
**Solution:**
- Ensure background handler is top-level function
- Check `@pragma('vm:entry-point')` annotation exists
- Verify Firebase is initialized in background handler

### Issue: iOS not receiving notifications
**Solution:**
- Verify APNs certificate is uploaded to Firebase
- Check Push Notifications capability is enabled
- Ensure device is not in Do Not Disturb mode
- Test on physical device (not simulator)

### Debug Commands
```bash
# Check Firebase configuration
flutter pub run firebase_core:check

# View Android logs
adb logcat | grep FCM

# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

---

## Message Payload Structure

### Notification + Data
```json
{
  "to": "FCM_TOKEN",
  "notification": {
    "title": "New Ride Request",
    "body": "Pickup at 123 Main St",
    "sound": "default"
  },
  "data": {
    "ride_id": "12345",
    "pickup_lat": "40.7128",
    "pickup_lng": "-74.0060",
    "type": "new_ride"
  },
  "priority": "high"
}
```

### Data-Only (Silent Notification)
```json
{
  "to": "FCM_TOKEN",
  "data": {
    "ride_id": "12345",
    "status": "cancelled",
    "type": "ride_update"
  },
  "priority": "high"
}
```

---

## Best Practices

1. **Token Management**
   - Store token in backend database
   - Update token on refresh
   - Handle token expiration

2. **Message Handling**
   - Always include `data` payload for custom actions
   - Use `priority: high` for time-sensitive messages
   - Keep notification text concise

3. **User Experience**
   - Request permissions at appropriate time
   - Explain why notifications are needed
   - Allow users to customize notification preferences

4. **Security**
   - Never expose Server Key in client code
   - Validate message data before processing
   - Use HTTPS for backend communication

---

## Additional Resources

- [Firebase Messaging Documentation](https://firebase.google.com/docs/cloud-messaging)
- [FlutterFire Documentation](https://firebase.flutter.dev/docs/messaging/overview)
- [FCM HTTP v1 API](https://firebase.google.com/docs/reference/fcm/rest/v1/projects.messages)
- [Local Notifications Plugin](https://pub.dev/packages/flutter_local_notifications)

---

**Setup Complete! 🎉**

Your Driver App is now configured to receive Firebase Cloud Messages.
