import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:workspace_booking/core/constants/app_keys.dart';
import 'package:workspace_booking/core/cubit/data/data_state.dart';

class SecureStorageHelper {
  final FlutterSecureStorage _storage;
  SecureStorageHelper({FlutterSecureStorage? storage})
    : _storage =
          storage ?? const FlutterSecureStorage(aOptions: AndroidOptions());

  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  Future<String?> read(String key) => _storage.read(key: key);

  Future<void> delete(String key) => _storage.delete(key: key);

  Future<bool> contains(String key) => _storage.containsKey(key: key);

  Future<void> writeJson(String key, Map<String, dynamic> json) =>
      write(key, jsonEncode(json));

  Future<Map<String, dynamic>?> readJson(String key) async {
    final raw = await read(key);
    if (raw == null) return null;
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      await delete(key);
      return null;
    }
  }

  Future<void> saveData(UserData data) =>
      writeJson(AppKeys.userDataKey, data.toJson());

  Future<UserData?> readData() async {
    final json = await readJson(AppKeys.userDataKey);
    if (json == null) return null;
    try {
      return UserData.fromJson(json);
    } catch (_) {
      await delete(AppKeys.userDataKey);
      return null;
    }
  }

  Future<void> clearData() => delete(AppKeys.userDataKey);

  Future<void> hasData() => contains(AppKeys.userDataKey);
}
