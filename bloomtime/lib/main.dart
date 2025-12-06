import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
import 'services/database_service.dart';
import 'services/tts_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp();
  
  // Initialize database
  await DatabaseService.instance.database;
  
  // Initialize TTS service
  await TTSService().initialize();
  
  runApp(const BloomTimeApp());
}

class BloomTimeApp extends StatelessWidget {
  const BloomTimeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BloomTime',
      theme: AppTheme.calmTheme,
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: const TextScaler.linear(1.2), // Larger text for accessibility
          ),
          child: child!,
        );
      },
    );
  }
}