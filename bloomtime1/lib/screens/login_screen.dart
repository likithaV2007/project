import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../services/auth_service.dart';
import '../services/tts_service.dart';
import '../widgets/autism_friendly_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthService _authService = AuthService();
  final TTSService _ttsService = TTSService();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLogo(),
              const SizedBox(height: 48),
              _buildWelcomeText(),
              const SizedBox(height: 48),
              _buildLoginButtons(),
              const SizedBox(height: 24),
              _buildPrivacyNote(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Icon(
        Icons.favorite,
        size: 64,
        color: Colors.white,
      ),
    );
  }

  Widget _buildWelcomeText() {
    return Column(
      children: [
        const Text(
          'Welcome to BloomTime',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryColor,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        const Text(
          'Your safe space for period tracking and support',
          style: TextStyle(
            fontSize: 16,
            color: AppTheme.textMedium,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildLoginButtons() {
    return Column(
      children: [
        AutismFriendlyButton(
          text: 'Sign in with Google',
          onPressed: _isLoading ? () {} : () => _signInWithGoogle(),
          icon: Icons.login,
          isLarge: true,
        ),
        const SizedBox(height: 16),
        AutismFriendlyButton(
          text: 'Continue Anonymously',
          onPressed: _isLoading ? () {} : () => _signInAnonymously(),
          icon: Icons.privacy_tip,
          isPrimary: false,
          isLarge: true,
        ),
      ],
    );
  }

  Widget _buildPrivacyNote() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text(
        'Your privacy is our priority. All data is encrypted and secure.',
        style: TextStyle(
          fontSize: 14,
          color: AppTheme.textMedium,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Future<void> _signInWithGoogle() async {
    setState(() => _isLoading = true);
    try {
      await _authService.signInWithGoogle();
      _ttsService.speak('Signed in successfully');
    } catch (e) {
      _ttsService.speak('Sign in failed');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Sign in failed: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _signInAnonymously() async {
    setState(() => _isLoading = true);
    try {
      await _authService.signInAnonymously();
      _ttsService.speak('Signed in anonymously');
    } catch (e) {
      _ttsService.speak('Anonymous sign in failed');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Anonymous sign in failed: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }
}