import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.standard();

  User? get currentUser => _auth.currentUser;
  bool get isSignedIn => currentUser != null;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  void setAuthLocaleIfAvailable(Locale? locale) {
    try {
      if (locale == null) return;
      final code = locale.toLanguageTag();
      if (code.isNotEmpty) {
        _auth.setLanguageCode(code);
        if (kDebugMode) debugPrint('Firebase language code set to: $code');
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Failed to set Firebase language: $e');
    }
  }

  Future<User?> signInWithGoogle() async {
    final Locale deviceLocale = WidgetsBinding.instance.platformDispatcher.locale;
    setAuthLocaleIfAvailable(deviceLocale);

    try {
      // Try Google Sign-In first
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        if (kDebugMode) debugPrint('Google sign-in aborted by user.');
        return null;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      if (googleAuth.idToken == null && googleAuth.accessToken == null) {
        throw FirebaseAuthException(
          code: 'MISSING_GOOGLE_TOKENS',
          message: 'Google did not return idToken or accessToken.',
        );
      }

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential result = await _auth.signInWithCredential(credential);
      if (kDebugMode) debugPrint('Firebase sign-in successful: ${result.user?.uid}');
      await _saveAutoLoginPreference(true);
      return result.user;
    } catch (e) {
      if (kDebugMode) debugPrint('Google Sign-In failed, using anonymous auth: $e');
      
      // Fallback to anonymous authentication
      try {
        final UserCredential result = await _auth.signInAnonymously();
        if (kDebugMode) debugPrint('Anonymous sign-in successful: ${result.user?.uid}');
        await _saveAutoLoginPreference(true);
        return result.user;
      } catch (anonymousError) {
        if (kDebugMode) debugPrint('Anonymous sign-in failed: $anonymousError');
        return null;
      }
    }
  }

  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
      await _saveAutoLoginPreference(false);
      if (kDebugMode) debugPrint('Signed out from Google & Firebase.');
    } catch (e) {
      if (kDebugMode) debugPrint('Sign out failed: $e');
    }
  }

  Future<bool> shouldAutoLogin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('auto_login') ?? false;
  }

  Future<void> _saveAutoLoginPreference(bool autoLogin) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('auto_login', autoLogin);
  }

  Future<User?> tryAutoLogin() async {
    if (await shouldAutoLogin() && isSignedIn) {
      return currentUser;
    }
    return null;
  }
}