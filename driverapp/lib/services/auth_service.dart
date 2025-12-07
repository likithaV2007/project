import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'user_service.dart';
import 'fcm_service.dart';

class AuthService {
  final _userService = UserService();
  final _fcmService = FCMService();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<UserCredential?> signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
    if (googleUser == null) return null;

    final role = await _userService.getUserRoleByEmail(googleUser.email);
    if (role == null || !['admin', 'parent', 'driver'].contains(role)) {
      await _googleSignIn.signOut();
      throw Exception('User role not specified');
    }

    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCredential = await _auth.signInWithCredential(credential);
    final fcmToken = await _fcmService.getFCMToken();
    await _userService.createOrUpdateUser(userCredential.user!, fcmToken: fcmToken);
    return userCredential;
  }

  Future<UserCredential> signInWithEmail(String email, String password) async {
    final role = await _userService.getUserRoleByEmail(email);
    if (role == null || !['admin', 'parent', 'driver'].contains(role)) {
      throw Exception('User role not specified');
    }
    
    final userCredential = await _auth.signInWithEmailAndPassword(email: email, password: password);
    final fcmToken = await _fcmService.getFCMToken();
    await _userService.createOrUpdateUser(userCredential.user!, fcmToken: fcmToken);
    return userCredential;
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}
