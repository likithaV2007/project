import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';

class GoogleAuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
  );

  static User? _currentUser;

  static User? get currentUser => _currentUser ?? _auth.currentUser;
  static String? get userEmail => currentUser?.email;
  static String? get userName => currentUser?.displayName;
  static String? get userPhotoUrl => currentUser?.photoURL;

  /// Auto login check
  static Future<bool> checkAutoLogin() async {
    try {
      // Use a timeout to prevent hanging
      final user = await Future.any([
        Future.value(_auth.currentUser),
        Future.delayed(const Duration(milliseconds: 500), () => null),
      ]);
      
      if (user != null) {
        _currentUser = user;
        return true;
      }
      return false;
    } catch (e) {
      print('Auto-login failed: $e');
      return false;
    }
  }

  /// Sign in with Google
  static Future<bool> signInWithGoogle() async {
    try {
      if (kIsWeb) {
        final provider = GoogleAuthProvider();
        final UserCredential userCredential =
            await _auth.signInWithPopup(provider);
        _currentUser = userCredential.user;
        return _currentUser != null;
      } else {
        // Clear any existing sign-in state
        await _googleSignIn.signOut();
        
        final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
        if (googleUser == null) {
          print('User cancelled Google sign-in');
          return false;
        }

        final GoogleSignInAuthentication googleAuth =
            await googleUser.authentication;

        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );

        final UserCredential userCredential =
            await _auth.signInWithCredential(credential);
        _currentUser = userCredential.user;
        
        if (_currentUser != null) {
          print('Sign-in successful: ${_currentUser!.email}');
          return true;
        }
        return false;
      }
    } catch (e) {
      print('Google sign-in error: $e');
      return false;
    }
  }

  /// Sign out
  static Future<void> signOut() async {
    try {
      if (!kIsWeb) {
        await _googleSignIn.signOut();
      }
      await _auth.signOut();
      _currentUser = null;
    } catch (e) {
      print('Error signing out: $e');
      _currentUser = null;
    }
  }
}
