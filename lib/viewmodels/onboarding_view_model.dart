import 'package:flutter/foundation.dart';

import '../core/constants/constants.dart';
import '../data/models/user_profile.dart';
import '../core/cubit/booking/profile_repository.dart';

class OnboardingViewModel extends ChangeNotifier {
  OnboardingViewModel(this._repo, {UserProfile? existing}) {
    if (existing != null) {
      nameAr = existing.nameAr;
      nameEn = existing.nameEn;
      phone = existing.phone;
      studentId = existing.studentId;
      email = existing.email;
      age = existing.age;
      gender = existing.gender;
      degree = existing.degree;
      college = existing.college;
      governorate = existing.governorate;
    }
  }

  final ProfileRepository _repo;

  String nameAr = '';
  String nameEn = '';
  String phone = '';
  String studentId = '';
  String email = '';
  String age = Options.ages[1];
  String gender = Options.genders.first;
  String degree = Options.degrees.first;
  String? college;
  String? governorate;
  bool saving = false;

  static String? required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'مطلوب' : null;

  static String? phoneValidator(String? v) =>
      RegExp(r'^01[0125]\d{8}$').hasMatch((v ?? '').trim())
      ? null
      : 'رقم موبايل مصري من 11 رقم';

  static String? emailValidator(String? v) =>
      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch((v ?? '').trim())
      ? null
      : 'إيميل غير صحيح';

  static String? pick(String? v) => v == null ? 'اختار من القايمة' : null;

  void setAge(String v) => _set(() => age = v);
  void setGender(String v) => _set(() => gender = v);
  void setDegree(String v) => _set(() => degree = v);
  void setCollege(String v) => _set(() => college = v);
  void setGovernorate(String v) => _set(() => governorate = v);

  void _set(VoidCallback change) {
    change();
    notifyListeners();
  }

  Future<void> save() async {
    saving = true;
    notifyListeners();
    await _repo.save(
      UserProfile(
        nameAr: nameAr.trim(),
        nameEn: nameEn.trim(),
        phone: phone.trim(),
        studentId: studentId.trim(),
        email: email.trim(),
        age: age,
        gender: gender,
        degree: degree,
        college: college!,
        governorate: governorate!,
      ),
    );
    saving = false;
    notifyListeners();
  }

  Future<void> clearAll() => _repo.clearAll();
}
