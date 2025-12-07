import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'services/auth_service.dart';
import 'services/user_service.dart';
import 'services/fcm_service.dart';
import 'pages/login_page.dart';
import 'pages/driver_home_page.dart';
import 'pages/admin_home_page.dart';
import 'pages/parent_home_page.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print('Background message: ${message.messageId}');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  
  final fcmService = FCMService();
  await fcmService.initialize();
  
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    print('📩 Notification: ${message.notification?.title} - ${message.notification?.body}');
    fcmService.showLocalNotification(message);
  });
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    
    return MaterialApp(
      title: 'Driver App',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
      home: StreamBuilder(
        stream: authService.authStateChanges,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          }
          if (snapshot.hasData) {
            return RoleBasedHome(uid: snapshot.data!.uid);
          }
          return const LoginPage();
        },
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class RoleBasedHome extends StatelessWidget {
  final String uid;
  const RoleBasedHome({super.key, required this.uid});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: UserService().getUserRole(uid),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator(color: Color(0xFF40189D))));
        }
        
        if (snapshot.hasError || !snapshot.hasData) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  const Text('Error loading user role', style: TextStyle(fontSize: 18)),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => AuthService().signOut(),
                    child: const Text('Sign Out'),
                  ),
                ],
              ),
            ),
          );
        }

        final role = snapshot.data!;
        switch (role) {
          case 'driver':
            return const DriverHomePage();
          case 'admin':
            return const AdminHomePage();
          case 'parent':
            return const ParentHomePage();
          default:
            return const DriverHomePage();
        }
      },
    );
  }
}
