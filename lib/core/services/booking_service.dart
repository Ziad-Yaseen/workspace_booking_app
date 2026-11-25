import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:workspace_booking/core/constants/constants.dart';
import 'package:workspace_booking/core/cubit/data/data_state.dart';

class BookingException implements Exception {
  final String message;
  BookingException(this.message);
  @override
  String toString() => message;
}

class BookingService {
  BookingService._();

  static Future<void> submit(UserData d, DateTime date) async {
    final body = {
      '${FormConfig.eDate}_year': '${date.year}',
      '${FormConfig.eDate}_month': '${date.month}',
      '${FormConfig.eDate}_day': '${date.day}',
      FormConfig.eNameAr: d.arabicName,
      FormConfig.eNameEn: d.englishName,
      FormConfig.eWhatsapp: d.phoneNumber,
      FormConfig.eMobile: d.phoneNumber,
      FormConfig.eStudentId: d.idNumber,
      FormConfig.eEmail: d.emailAddress,
      FormConfig.eAge: d.age.label,
      FormConfig.eGender: d.gender.label,
      FormConfig.eDegree: d.academicDegree.label,
      FormConfig.eCollege: d.college.label,
      FormConfig.eGovernorate1: d.governorate.label,
      FormConfig.eGovernorate2: d.governorate.label,
    };

    try {
      final res = await http
          .post(FormConfig.submitUrl, body: body)
          .timeout(const Duration(seconds: 20));
      if (res.statusCode >= 200 && res.statusCode < 400) return;
      throw BookingException('الفورم رفض الطلب (${res.statusCode})');
    } on SocketException {
      throw BookingException('مفيش اتصال بالإنترنت');
    } on http.ClientException {
      throw BookingException('مفيش اتصال بالإنترنت');
    } on TimeoutException {
      throw BookingException('الاتصال بطيء، حاول تاني');
    }
  }
}
