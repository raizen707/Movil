import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const _usersKey = 'usuarios';
  static const _sessionKey = 'usuario_actual';

  Future<Map<String, String>> _getUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_usersKey);
    if (raw == null || raw.trim().isEmpty) return {};

    final Map<String, dynamic> data = jsonDecode(raw);
    return data.map((key, value) => MapEntry(key, value as String));
  }

  Future<void> _saveUsers(Map<String, String> users) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usersKey, jsonEncode(users));
  }

  Future<bool> register(String usuario, String clave) async {
    final users = await _getUsers();
    if (users.containsKey(usuario)) return false;

    users[usuario] = clave;
    await _saveUsers(users);
    return true;
  }

  Future<bool> login(String usuario, String clave) async {
    final users = await _getUsers();
    if (users[usuario] != clave) return false;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionKey, usuario);
    return true;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }

  Future<String?> usuarioActual() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_sessionKey);
  }
}
