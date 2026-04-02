import 'package:hive/hive.dart';
import 'dart:convert';

class HiveLocalStorage {
  final Box box;

  HiveLocalStorage(this.box);

  // key-value ops
  Future<void> put(String key, dynamic value) async {
    await box.put(key, value);
  }

  Future<T?> get<T>(String key) async {
    return box.get(key) as T?;
  }

  Future<void> delete(String key) async {
    await box.delete(key);
  }

  Future<void> clear() async {
    await box.clear();
  }

  // keyed json ops — for cart items using item.id as key
  Future<void> putByKey(String key, Map<String, dynamic> value) async {
    await box.put(key, jsonEncode(value));
  }

  Future<void> deleteByKey(String key) async {
    await box.delete(key);
  }

  // collection ops
  Future<List<Map<String, dynamic>>> getAll() async {
    return box.values
        .map((e) => jsonDecode(e) as Map<String, dynamic>)
        .toList();
  }

  Future<void> putAll(List<Map<String, dynamic>> items) async {
    await box.clear();
    await box.addAll(items.map((e) => jsonEncode(e)).toList());
  }
}
