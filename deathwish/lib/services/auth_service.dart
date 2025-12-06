class AuthService {
  static bool _notificationsEnabled = true;
  static bool _isPrivate = false;
  
  static bool get notificationsEnabled => _notificationsEnabled;
  static set notificationsEnabled(bool value) => _notificationsEnabled = value;
  
  static bool get isPrivate => _isPrivate;
  static set isPrivate(bool value) => _isPrivate = value;
}