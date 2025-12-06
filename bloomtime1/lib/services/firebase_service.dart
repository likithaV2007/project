import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/cycle_entry.dart';
import '../models/user_model.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> initialize() async {
    await Firebase.initializeApp();
  }

  // User operations
  Future<void> saveUser(UserModel user) async {
    await _firestore.collection('users').doc(user.id).set(user.toMap());
  }

  Future<UserModel?> getUser(String userId) async {
    final doc = await _firestore.collection('users').doc(userId).get();
    if (doc.exists) {
      return UserModel.fromMap(doc.data()!);
    }
    return null;
  }

  Future<void> updateUserPreferences(String userId, UserPreferences preferences) async {
    await _firestore.collection('users').doc(userId).update({
      'preferences': preferences.toMap(),
    });
  }

  // Cycle entry operations
  Future<void> saveCycleEntry(CycleEntry entry) async {
    await _firestore
        .collection('users')
        .doc(entry.userId)
        .collection('cycles')
        .doc(entry.id)
        .set(entry.toMap());
  }

  Future<List<CycleEntry>> getCycleEntries(String userId, {DateTime? startDate, DateTime? endDate}) async {
    Query query = _firestore
        .collection('users')
        .doc(userId)
        .collection('cycles')
        .orderBy('date', descending: true);

    if (startDate != null) {
      query = query.where('date', isGreaterThanOrEqualTo: startDate.toIso8601String());
    }
    if (endDate != null) {
      query = query.where('date', isLessThanOrEqualTo: endDate.toIso8601String());
    }

    final snapshot = await query.get();
    return snapshot.docs.map((doc) => CycleEntry.fromMap(doc.data() as Map<String, dynamic>)).toList();
  }

  Future<void> deleteCycleEntry(String userId, String entryId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('cycles')
        .doc(entryId)
        .delete();
  }

  // Media operations
  Future<void> saveMediaMetadata(String userId, String entryId, Map<String, dynamic> metadata) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('media')
        .add({
      'entryId': entryId,
      'metadata': metadata,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Privacy and data export
  Future<Map<String, dynamic>> exportUserData(String userId) async {
    final userData = await getUser(userId);
    final cycleEntries = await getCycleEntries(userId);
    
    return {
      'user': userData?.toMap(),
      'cycles': cycleEntries.map((e) => e.toMap()).toList(),
      'exportedAt': DateTime.now().toIso8601String(),
    };
  }

  Future<void> deleteAllUserData(String userId) async {
    final batch = _firestore.batch();
    
    // Delete cycle entries
    final cycleSnapshot = await _firestore
        .collection('users')
        .doc(userId)
        .collection('cycles')
        .get();
    
    for (final doc in cycleSnapshot.docs) {
      batch.delete(doc.reference);
    }
    
    // Delete media metadata
    final mediaSnapshot = await _firestore
        .collection('users')
        .doc(userId)
        .collection('media')
        .get();
    
    for (final doc in mediaSnapshot.docs) {
      batch.delete(doc.reference);
    }
    
    // Delete user document
    batch.delete(_firestore.collection('users').doc(userId));
    
    await batch.commit();
  }
}