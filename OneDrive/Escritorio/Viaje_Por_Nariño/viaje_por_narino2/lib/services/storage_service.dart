import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const _userKey = 'user_profile';
  final SharedPreferences prefs;
  StorageService(this.prefs);

  UserData? getUser() {
    final s = prefs.getString(_userKey);
    if (s == null) return null;
    final m = jsonDecode(s) as Map<String, dynamic>;
    return UserData.fromMap(m);
  }

  Future<bool> saveUser(UserData user) async {
    return prefs.setString(_userKey, jsonEncode(user.toMap()));
  }

  Future<void> clearUser() async {
    await prefs.remove(_userKey);
  }
}

class UserData {
  final String name;
  final String email;
  UserData({required this.name, required this.email});

  Map<String, dynamic> toMap() => {'name': name, 'email': email};
  factory UserData.fromMap(Map<String, dynamic> m) => UserData(
        name: m['name'] ?? '',
        email: m['email'] ?? '',
      );
}
