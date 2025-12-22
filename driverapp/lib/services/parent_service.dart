import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/parent.dart';
import '../models/child.dart';
import '../models/van.dart';
import '../models/trip.dart';
import '../models/notification_item.dart';
import 'mock_parent_service.dart';

class ParentService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<Parent?> getParent(String parentId) {
    return _firestore.collection('parents').doc(parentId).snapshots().map(
      (doc) => doc.exists ? Parent.fromMap(doc.data()!, doc.id) : MockParentService.getMockParent(parentId),
    ).handleError((error) {
      return MockParentService.getMockParent(parentId);
    });
  }

  Stream<List<Child>> getChildren(List<String> childrenIds) {
    if (childrenIds.isEmpty) return Stream.value([]);
    return _firestore.collection('children')
      .where(FieldPath.documentId, whereIn: childrenIds)
      .snapshots()
      .map((snapshot) => snapshot.docs.map((doc) => Child.fromMap(doc.data(), doc.id)).toList());
  }

  Stream<Van?> getVan(String vanId) {
    if (vanId.isEmpty) return Stream.value(null);
    return _firestore.collection('vans').doc(vanId).snapshots()
      .map((doc) => doc.exists ? Van.fromMap(doc.data()!, doc.id) : null);
  }

  Stream<Trip?> getActiveTrip(String vanId) {
    if (vanId.isEmpty) return Stream.value(null);
    return _firestore.collection('trips')
      .where('vanId', isEqualTo: vanId)
      .where('status', isEqualTo: 'active')
      .limit(1)
      .snapshots()
      .map((snapshot) => snapshot.docs.isNotEmpty 
        ? Trip.fromMap(snapshot.docs.first.data(), snapshot.docs.first.id) 
        : null);
  }

  Stream<List<NotificationItem>> getNotifications(String parentId) {
    return _firestore.collection('notifications')
      .where('parentId', isEqualTo: parentId)
      .orderBy('timestamp', descending: true)
      .limit(50)
      .snapshots()
      .map((snapshot) => snapshot.docs.map((doc) => NotificationItem.fromMap(doc.data(), doc.id)).toList());
  }

  Future<void> linkChild(String parentId, String parentCode) async {
    final childQuery = await _firestore.collection('children').where('parentCode', isEqualTo: parentCode).limit(1).get();
    if (childQuery.docs.isEmpty) throw Exception('Invalid parent code');
    
    final childId = childQuery.docs.first.id;
    await _firestore.collection('parents').doc(parentId).update({
      'childrenIds': FieldValue.arrayUnion([childId])
    });
    await _firestore.collection('children').doc(childId).update({'parentId': parentId});
  }

  Future<void> updateNotificationPreferences(String parentId, Map<String, bool> preferences) async {
    await _firestore.collection('parents').doc(parentId).update({'notificationPreferences': preferences});
  }

  Future<void> markNotificationAsRead(String notificationId) async {
    await _firestore.collection('notifications').doc(notificationId).update({'isRead': true});
  }
}
