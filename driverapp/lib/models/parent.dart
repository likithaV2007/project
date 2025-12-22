class Parent {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String parentCode;
  final List<String> childrenIds;
  final Map<String, bool> notificationPreferences;

  Parent({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.parentCode,
    required this.childrenIds,
    required this.notificationPreferences,
  });

  factory Parent.fromMap(Map<String, dynamic> map, String id) {
    return Parent(
      id: id,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      parentCode: map['parentCode'] ?? '',
      childrenIds: List<String>.from(map['childrenIds'] ?? []),
      notificationPreferences: Map<String, bool>.from(map['notificationPreferences'] ?? {
        'tripStart': true,
        'childPickup': true,
        'childDropoff': true,
        'delays': true,
      }),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'parentCode': parentCode,
      'childrenIds': childrenIds,
      'notificationPreferences': notificationPreferences,
    };
  }
}
