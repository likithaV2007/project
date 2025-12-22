class Child {
  final String id;
  final String name;
  final String grade;
  final String school;
  final String parentId;
  final String vanId;
  final Map<String, double> homeLocation;
  final String status;
  final String? photoUrl;

  Child({
    required this.id,
    required this.name,
    required this.grade,
    required this.school,
    required this.parentId,
    required this.vanId,
    required this.homeLocation,
    required this.status,
    this.photoUrl,
  });

  factory Child.fromMap(Map<String, dynamic> map, String id) {
    return Child(
      id: id,
      name: map['name'] ?? '',
      grade: map['grade'] ?? '',
      school: map['school'] ?? '',
      parentId: map['parentId'] ?? '',
      vanId: map['vanId'] ?? '',
      homeLocation: Map<String, double>.from(map['homeLocation'] ?? {'lat': 0.0, 'lng': 0.0}),
      status: map['status'] ?? 'not_picked',
      photoUrl: map['photoUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'grade': grade,
      'school': school,
      'parentId': parentId,
      'vanId': vanId,
      'homeLocation': homeLocation,
      'status': status,
      'photoUrl': photoUrl,
    };
  }
}
