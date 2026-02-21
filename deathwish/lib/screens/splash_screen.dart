import 'package:flutter/material.dart';
import 'main_navigation_wrapper.dart';
import 'login_screen.dart';
import 'home_screen.dart';
import '../utils/app_colors.dart';
import '../services/google_auth_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  int _currentScreen = 0;

  @override
  void initState() {
    super.initState();
    _startSequence();
  }

  void _startSequence() async {
    // Start authentication check immediately
    final authFuture = GoogleAuthService.checkAutoLogin();
    
    // Show minimal splash animation while checking auth
    await Future.delayed(const Duration(milliseconds: 800));
    
    if (mounted) {
      final isLoggedIn = await authFuture;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => isLoggedIn ? const MainNavigationWrapper() : const LoginScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo.png.png',
              width: 300,
              height: 300,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.favorite,
                  color: Colors.white,
                  size: 80,
                );
              },
            ),
            const SizedBox(height: 24),
            const Text(
              'Death Wish',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _getSubtitle(),
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 40),
            _buildIndicator(),
          ],
        ),
      ),
    );
  }

  String _getSubtitle() {
    switch (_currentScreen) {
      case 0:
        return 'Live your dreams';
      case 1:
        return 'Loading your wishes...';
      case 2:
        return 'Welcome back!';
      default:
        return 'Live your dreams';
    }
  }

  Widget _buildIndicator() {
    if (_currentScreen == 0) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(3, (index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(4),
          ),
        )),
      );
    } else if (_currentScreen == 1) {
      return Container(
        width: 200,
        height: 4,
        decoration: BoxDecoration(
          color: Colors.grey[800],
          borderRadius: BorderRadius.circular(2),
        ),
        child: FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: 0.6,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      );
    } else {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.check,
              color: Colors.black,
              size: 14,
            ),
          ),
          const SizedBox(width: 8),
          const Text(
            'Redirecting...',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      );
    }
  }
}