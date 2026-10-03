import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:workspace_booking/core/constants/constants.dart';
import 'package:workspace_booking/data/models/user_profile.dart';

class BookingResult {
  const BookingResult.success() : ok = true, reason = '';
  const BookingResult.failure(this.reason) : ok = false;

  final bool ok;
  final String reason;
}

class BookingRepository {
  Future<BookingResult> book(UserProfile p, DateTime day) async {
    final body = <String, String>{
      '${FormConfig.eDate}_year': '${day.year}',
      '${FormConfig.eDate}_month': '${day.month}',
      '${FormConfig.eDate}_day': '${day.day}',
      FormConfig.eNameAr: p.nameAr,
      FormConfig.eNameEn: p.nameEn,
      FormConfig.eWhatsapp: p.phone,
      FormConfig.eMobile: p.phone,
      FormConfig.eStudentId: p.studentId,
      FormConfig.eEmail: p.email,
      FormConfig.eAge: p.age,
      FormConfig.eGender: p.gender,
      FormConfig.eDegree: p.degree,
      FormConfig.eCollege: p.college,
      FormConfig.eGovernorate1: p.governorate,
      FormConfig.eGovernorate2: p.governorate,
    };

    try {
      final res = await http
          .post(FormConfig.submitUrl, body: body)
          .timeout(const Duration(seconds: 20));

      final location = res.headers['location'] ?? '';
      final askedForLogin = location.contains('accounts.google.com');
      final accepted =
          res.statusCode == 200 ||
          res.statusCode == 302 ||
          res.statusCode == 303;

      if (accepted && !askedForLogin) return const BookingResult.success();
      if (askedForLogin)
        return const BookingResult.failure('الفورم بيطلب تسجيل دخول');
      return BookingResult.failure('الفورم رفض الطلب (${res.statusCode})');
    } on SocketException {
      return const BookingResult.failure('مفيش اتصال بالإنترنت');
    } on TimeoutException {
      return const BookingResult.failure('الاتصال بطيء، جرّب تاني');
    } catch (_) {
      return const BookingResult.failure('حصل خطأ غير متوقع');
    }
  }
}
