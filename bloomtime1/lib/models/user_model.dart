class UserModel {
  final String id;
  final String name;
  final String email;
  final String? googleUid;
  final UserRole role;
  final UserPreferences preferences;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.googleUid,
    required this.role,
    required this.preferences,
    required this.createdAt,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      googleUid: map['googleUid'],
      role: UserRole.values.firstWhere(
        (e) => e.toString() == 'UserRole.${map['role']}',
        orElse: () => UserRole.user,
      ),
      preferences: UserPreferences.fromMap(map['preferences'] ?? {}),
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'googleUid': googleUid,
      'role': role.toString().split('.').last,
      'preferences': preferences.toMap(),
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

enum UserRole { user, caregiver }

class UserPreferences {
  final bool darkMode;
  final bool lowMotionMode;
  final bool ttsEnabled;
  final bool sensoryMode;
  final String language;

  UserPreferences({
    this.darkMode = false,
    this.lowMotionMode = false,
    this.ttsEnabled = false,
    this.sensoryMode = true,
    this.language = 'en',
  });

  factory UserPreferences.fromMap(Map<String, dynamic> map) {
    return UserPreferences(
      darkMode: map['darkMode'] ?? false,
      lowMotionMode: map['lowMotionMode'] ?? false,
      ttsEnabled: map['ttsEnabled'] ?? false,
      sensoryMode: map['sensoryMode'] ?? true,
      language: map['language'] ?? 'en',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'darkMode': darkMode,
      'lowMotionMode': lowMotionMode,
      'ttsEnabled': ttsEnabled,
      'sensoryMode': sensoryMode,
      'language': language,
    };
  }

  UserPreferences copyWith({
    bool? darkMode,
    bool? lowMotionMode,
    bool? ttsEnabled,
    bool? sensoryMode,
    String? language,
  }) {
    return UserPreferences(
      darkMode: darkMode ?? this.darkMode,
      lowMotionMode: lowMotionMode ?? this.lowMotionMode,
      ttsEnabled: ttsEnabled ?? this.ttsEnabled,
      sensoryMode: sensoryMode ?? this.sensoryMode,
      language: language ?? this.language,
    );
  }
}