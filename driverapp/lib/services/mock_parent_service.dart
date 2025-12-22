import '../models/parent.dart';

class MockParentService {
  static Parent getMockParent(String parentId) {
    return Parent(
      id: parentId,
      name: 'John Doe',
      email: 'parent@test.com',
      phone: '+1234567890',
      parentCode: 'PARENT123',
      childrenIds: ['child1', 'child2'],
      notificationPreferences: {
        'tripStart': true,
        'childPickup': true,
        'childDropoff': true,
        'delays': true,
      },
    );
  }
}
