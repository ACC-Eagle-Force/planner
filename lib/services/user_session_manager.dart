import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class UserSessionManager {
  static const String _keyIsFirstTime = 'is_first_time';
  static const String _keyOnboardingCompleted = 'onboarding_completed';
  static const String _keyUserData = 'user_data';
  static const String _keyUserName = 'user_name';
  static const String _keyUserEmail = 'user_email';
  static const String _keyUserAvatar = 'user_avatar';
  static const String _keyAppVersion = 'app_version';
  static const String _keyLastLoginDate = 'last_login_date';
  static const String _keyLoginCount = 'login_count';
  static const String _keyUserPreferences = 'user_preferences';
  static const String _keyQuickSetupCompleted = 'quick_setup_completed';

  static UserSessionManager? _instance;
  static SharedPreferences? _prefs;

  UserSessionManager._();

  static Future<UserSessionManager> getInstance() async {
    _instance ??= UserSessionManager._();
    _prefs ??= await SharedPreferences.getInstance();
    return _instance!;
  }

  // First time user detection
  Future<bool> isFirstTime() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsFirstTime) ?? true;
  }

  Future<void> setFirstTimeCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsFirstTime, false);
  }

  // Onboarding completion tracking
  Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyOnboardingCompleted) ?? false;
  }

  Future<void> setOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyOnboardingCompleted, true);
  }

  // Quick setup completion tracking
  Future<bool> isQuickSetupCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyQuickSetupCompleted) ?? false;
  }

  Future<void> setQuickSetupCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyQuickSetupCompleted, true);
  }

  // User data management
  Future<void> saveUserData(UserData userData) async {
    final prefs = await SharedPreferences.getInstance();
    final userDataJson = jsonEncode(userData.toJson());
    await prefs.setString(_keyUserData, userDataJson);
  }

  Future<UserData?> getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final userDataJson = prefs.getString(_keyUserData);
    if (userDataJson != null) {
      final userDataMap = jsonDecode(userDataJson) as Map<String, dynamic>;
      return UserData.fromJson(userDataMap);
    }
    return null;
  }

  // Individual user fields
  Future<void> saveUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserName, name);
  }

  Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserName);
  }

  Future<void> saveUserEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserEmail, email);
  }

  Future<String?> getUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserEmail);
  }

  Future<void> saveUserAvatar(String avatarPath) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserAvatar, avatarPath);
  }

  Future<String?> getUserAvatar() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserAvatar);
  }

  // App version tracking
  Future<void> saveAppVersion(String version) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyAppVersion, version);
  }

  Future<String?> getAppVersion() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyAppVersion);
  }

  // Login tracking
  Future<void> updateLastLoginDate() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now().toIso8601String();
    await prefs.setString(_keyLastLoginDate, now);

    // Increment login count
    final currentCount = prefs.getInt(_keyLoginCount) ?? 0;
    await prefs.setInt(_keyLoginCount, currentCount + 1);
  }

  Future<DateTime?> getLastLoginDate() async {
    final prefs = await SharedPreferences.getInstance();
    final dateString = prefs.getString(_keyLastLoginDate);
    if (dateString != null) {
      return DateTime.parse(dateString);
    }
    return null;
  }

  Future<int> getLoginCount() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyLoginCount) ?? 0;
  }

  // User preferences
  Future<void> saveUserPreferences(UserPreferences preferences) async {
    final prefs = await SharedPreferences.getInstance();
    final preferencesJson = jsonEncode(preferences.toJson());
    await prefs.setString(_keyUserPreferences, preferencesJson);
  }

  Future<UserPreferences?> getUserPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final preferencesJson = prefs.getString(_keyUserPreferences);
    if (preferencesJson != null) {
      final preferencesMap =
          jsonDecode(preferencesJson) as Map<String, dynamic>;
      return UserPreferences.fromJson(preferencesMap);
    }
    return null;
  }

  // Clear all user data (for logout)
  Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUserData);
    await prefs.remove(_keyUserName);
    await prefs.remove(_keyUserEmail);
    await prefs.remove(_keyUserAvatar);
    await prefs.remove(_keyLastLoginDate);
    await prefs.remove(_keyLoginCount);
    await prefs.remove(_keyUserPreferences);
    await prefs.remove(_keyOnboardingCompleted);
    await prefs.remove(_keyQuickSetupCompleted);
    // Keep _keyIsFirstTime and _keyAppVersion
  }

  // Reset app (for testing or fresh start)
  Future<void> resetApp() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  // Check if user has completed initial setup
  Future<bool> hasCompletedInitialSetup() async {
    final onboardingCompleted = await isOnboardingCompleted();
    final quickSetupCompleted = await isQuickSetupCompleted();
    return onboardingCompleted && quickSetupCompleted;
  }

  // Get user session summary
  Future<UserSessionSummary> getSessionSummary() async {
    final isFirstTime = await this.isFirstTime();
    final onboardingCompleted = await isOnboardingCompleted();
    final quickSetupCompleted = await isQuickSetupCompleted();
    final userData = await getUserData();
    final loginCount = await getLoginCount();
    final lastLogin = await getLastLoginDate();
    final preferences = await getUserPreferences();

    return UserSessionSummary(
      isFirstTime: isFirstTime,
      onboardingCompleted: onboardingCompleted,
      quickSetupCompleted: quickSetupCompleted,
      userData: userData,
      loginCount: loginCount,
      lastLoginDate: lastLogin,
      preferences: preferences,
    );
  }
}

// User data model
class UserData {
  final String? id;
  final String? name;
  final String? email;
  final String? avatar;
  final DateTime? createdAt;
  final DateTime? lastUpdated;

  UserData({
    this.id,
    this.name,
    this.email,
    this.avatar,
    this.createdAt,
    this.lastUpdated,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatar': avatar,
      'createdAt': createdAt?.toIso8601String(),
      'lastUpdated': lastUpdated?.toIso8601String(),
    };
  }

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      avatar: json['avatar'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
      lastUpdated: json['lastUpdated'] != null
          ? DateTime.parse(json['lastUpdated'])
          : null,
    );
  }

  UserData copyWith({
    String? id,
    String? name,
    String? email,
    String? avatar,
    DateTime? createdAt,
    DateTime? lastUpdated,
  }) {
    return UserData(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      createdAt: createdAt ?? this.createdAt,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

// User preferences model
class UserPreferences {
  final bool pushNotificationsEnabled;
  final bool clipboardAccessEnabled;
  final bool cloudSyncEnabled;
  final String themeMode;
  final String language;
  final bool darkModeEnabled;

  UserPreferences({
    this.pushNotificationsEnabled = true,
    this.clipboardAccessEnabled = true,
    this.cloudSyncEnabled = true,
    this.themeMode = 'system',
    this.language = 'en',
    this.darkModeEnabled = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'pushNotificationsEnabled': pushNotificationsEnabled,
      'clipboardAccessEnabled': clipboardAccessEnabled,
      'cloudSyncEnabled': cloudSyncEnabled,
      'themeMode': themeMode,
      'language': language,
      'darkModeEnabled': darkModeEnabled,
    };
  }

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      pushNotificationsEnabled: json['pushNotificationsEnabled'] ?? true,
      clipboardAccessEnabled: json['clipboardAccessEnabled'] ?? true,
      cloudSyncEnabled: json['cloudSyncEnabled'] ?? true,
      themeMode: json['themeMode'] ?? 'system',
      language: json['language'] ?? 'en',
      darkModeEnabled: json['darkModeEnabled'] ?? false,
    );
  }

  UserPreferences copyWith({
    bool? pushNotificationsEnabled,
    bool? clipboardAccessEnabled,
    bool? cloudSyncEnabled,
    String? themeMode,
    String? language,
    bool? darkModeEnabled,
  }) {
    return UserPreferences(
      pushNotificationsEnabled:
          pushNotificationsEnabled ?? this.pushNotificationsEnabled,
      clipboardAccessEnabled:
          clipboardAccessEnabled ?? this.clipboardAccessEnabled,
      cloudSyncEnabled: cloudSyncEnabled ?? this.cloudSyncEnabled,
      themeMode: themeMode ?? this.themeMode,
      language: language ?? this.language,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
    );
  }
}

// Session summary model
class UserSessionSummary {
  final bool isFirstTime;
  final bool onboardingCompleted;
  final bool quickSetupCompleted;
  final UserData? userData;
  final int loginCount;
  final DateTime? lastLoginDate;
  final UserPreferences? preferences;

  UserSessionSummary({
    required this.isFirstTime,
    required this.onboardingCompleted,
    required this.quickSetupCompleted,
    this.userData,
    required this.loginCount,
    this.lastLoginDate,
    this.preferences,
  });

  bool get hasCompletedInitialSetup =>
      onboardingCompleted && quickSetupCompleted;
  bool get isReturningUser => loginCount > 1;
}
