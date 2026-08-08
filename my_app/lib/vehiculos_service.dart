import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'vehiculos.dart';

class VehiculosService {
  static const _key = 'vehiculos';

  Future<List<Vehiculos>> getAll() async {
    // Obtener todos los vehículos almacenados en SharedPreferences
    final prefs =
        await SharedPreferences.getInstance(); // SharedPreferences es una clase que permite almacenar datos de forma persistente en el dispositivo del usuario. Se utiliza para guardar configuraciones, preferencias y otros datos simples. En este caso, se está utilizando para almacenar la lista de vehículos.
    final raw = prefs.getString(_key);
    if (raw == null || raw.trim().isEmpty) return [];

    final List<dynamic> data = jsonDecode(raw);
    return data.map((item) => Vehiculos.fromJson(item)).toList();
  }

  Future<void> _saveAll(List<Vehiculos> items) async {
    final prefs = await SharedPreferences.getInstance();
    final data = items.map((item) => item.toJson()).toList();
    await prefs.setString(_key, jsonEncode(data));
  }

  Future<void> create(Vehiculos vehiculo) async {
    final items = await getAll();
    items.add(vehiculo);
    await _saveAll(items);
  }

  Future<void> update(Vehiculos vehiculo) async {
    final items = await getAll();
    final index = items.indexWhere((item) => item.id == vehiculo.id);
    if (index != -1) {
      items[index] = vehiculo;
      await _saveAll(items);
    }
  }

  Future<void> delete(String id) async {
    final items = await getAll();
    items.removeWhere((item) => item.id == id);
    await _saveAll(items);
  }
}
