import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'storage_service.dart';

class AuthService extends ChangeNotifier {
  static const _userListKey = 'registered_users';
  static const _currentUserKey = 'current_user';

  late SharedPreferences _prefs;
  UserData? _currentUser;

  /// 🔹 Inicializa el servicio y restaura la sesión local
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    final current = _prefs.getString(_currentUserKey);
    if (current != null) {
      try {
        _currentUser = UserData.fromMap(jsonDecode(current));
      } catch (e) {
        // Si algo falla al decodificar, limpiamos el usuario corrupto
        await _prefs.remove(_currentUserKey);
      }
    }
    notifyListeners();
  }

  /// 🔹 Getters
  UserData? get currentUser => _currentUser;
  UserData? get user => _currentUser;
  bool get loggedIn => _currentUser != null;

  /// 🔹 Registrar un nuevo usuario localmente
  Future<bool> register(String name, String email, String password) async {
    final users = _getAllUsers();

    // Evitar duplicados
    if (users.any((u) => u['email'] == email)) return false;

    // Guardar nuevo usuario
    users.add({'name': name, 'email': email, 'password': password});
    await _prefs.setString(_userListKey, jsonEncode(users));

    // También iniciar sesión automáticamente (opcional)
    //_currentUser = UserData(name: name, email: email);
    //await _prefs.setString(_currentUserKey, jsonEncode(_currentUser!.toMap()));
    //notifyListeners();
    
    return true;
  }

  /// 🔹 Iniciar sesión con validación local
  Future<bool> login(String email, String password) async {
    final users = _getAllUsers();

    final user = users.firstWhere(
      (u) => u['email'] == email && u['password'] == password,
      orElse: () => {},
    );

    if (user.isEmpty) return false; // Usuario no existe

    _currentUser = UserData(name: user['name'], email: user['email']);
    await _prefs.setString(_currentUserKey, jsonEncode(_currentUser!.toMap()));
    notifyListeners();
    return true;
  }

  /// 🔹 Cerrar sesión y limpiar datos actuales
  Future<void> logout() async {
    _currentUser = null;
    await _prefs.remove(_currentUserKey);
    notifyListeners();
  }

  /// 🔹 Obtener lista completa de usuarios registrados
  List<Map<String, dynamic>> _getAllUsers() {
    final data = _prefs.getString(_userListKey);
    if (data == null || data.isEmpty) return [];
    try {
      return List<Map<String, dynamic>>.from(jsonDecode(data));
    } catch (_) {
      // Si el JSON está corrupto, lo limpiamos
      _prefs.remove(_userListKey);
      return [];
    }
  }
}
