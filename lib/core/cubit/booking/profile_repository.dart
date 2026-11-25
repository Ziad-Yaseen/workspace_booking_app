import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../data/models/user_profile.dart';

class ProfileRepository {
  static const _kProfile = 'profile';
  static const _kLastBooked = 'last_booked_for';

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<UserProfile?> load() async {
    final raw = await _storage.read(key: _kProfile);
    if (raw == null) return null;
    try {
      return UserProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> save(UserProfile p) =>
      _storage.write(key: _kProfile, value: jsonEncode(p.toJson()));

  Future<String?> lastBookedFor() => _storage.read(key: _kLastBooked);

  Future<void> setLastBookedFor(String day) =>
      _storage.write(key: _kLastBooked, value: day);

  Future<void> clearAll() => _storage.deleteAll();
}
