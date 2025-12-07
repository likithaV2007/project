import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> createOrUpdateUser(User user, {String? fcmToken}) async {
    final docRef = _firestore.collection('users').doc(user.uid);
    final doc = await docRef.get();
    
    if (!doc.exists) {
      await docRef.set({
        'email': user.email ?? '',
        'displayName': user.displayName ?? user.email?.split('@')[0] ?? 'User',
        'role': 'driver',
        'createdAt': Timestamp.now(),
        if (fcmToken != null) 'fcmToken': fcmToken,
      });
    } else if (fcmToken != null) {
      await docRef.update({'fcmToken': fcmToken});
    }
  }

  Future<String?> getUserRole(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (doc.exists) {
      return doc.data()?['role'] as String?;
    }
    return null;
  }

  Future<String?> getUserRoleByEmail(String email) async {
    final query = await _firestore.collection('users').where('email', isEqualTo: email).limit(1).get();
    if (query.docs.isNotEmpty) {
      return query.docs.first.data()['role'] as String?;
    }
    return null;
  }
}
