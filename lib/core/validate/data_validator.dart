import 'package:workspace_booking/core/cubit/data/data_state.dart';

class DataValidator {
  const DataValidator._();

  static String normalizeDigits(String input) {
    final buffer = StringBuffer();
    for (final unit in input.runes) {
      if (unit >= 0x0660 && unit <= 0x0669) {
        buffer.writeCharCode(unit - 0x0660 + 0x30);
      } else if (unit >= 0x06F0 && unit <= 0x06F9) {
        buffer.writeCharCode(unit - 0x06F0 + 0x30);
      } else {
        buffer.writeCharCode(unit);
      }
    }
    return buffer.toString();
  }

  static String cleanName(String input) =>
      input.trim().replaceAll(RegExp(r'\s+'), ' ');

  static final RegExp _arabicName = RegExp(
    r'^[\u0621-\u064A]+( [\u0621-\u064A]+)+$',
  );
  static final RegExp _englishName = RegExp(
    r"^[A-Za-z][A-Za-z'\-]*( [A-Za-z][A-Za-z'\-]*)+$",
  );

  static String? arabicName(String value) {
    final v = cleanName(value);
    if (v.isEmpty) return 'ادخل الاسم بالعربي';
    if (!_arabicName.hasMatch(v)) {
      return 'الاسم لازم يكون حروف عربي بس ومن كلمتين على الأقل';
    }
    if (v.length < 5) return 'الاسم قصير جدا';
    if (v.length > 100) return 'الاسم طويل جدا';
    return null;
  }

  static String? englishName(String value) {
    final v = cleanName(value);
    if (v.isEmpty) return 'ادخل الاسم بالانجليزي';
    if (!_englishName.hasMatch(v)) {
      return 'الاسم لازم يكون حروف انجليزي بس ومن كلمتين على الأقل';
    }
    if (v.length < 5) return 'الاسم قصير جدا';
    if (v.length > 100) return 'الاسم طويل جدا';
    return null;
  }

  static final RegExp _egyptPhone = RegExp(r'^01[0125]\d{8}$');

  static String? normalizePhone(String value) {
    var v = normalizeDigits(value).replaceAll(RegExp(r'[\s\-().]'), '');
    if (v.startsWith('+20')) {
      v = '0${v.substring(3)}';
    } else if (v.startsWith('0020')) {
      v = '0${v.substring(4)}';
    } else if (v.startsWith('20') && v.length == 12) {
      v = '0${v.substring(2)}';
    }
    return _egyptPhone.hasMatch(v) ? v : null;
  }

  static String? phone(String value) {
    if (value.trim().isEmpty) return 'ادخل رقم الهاتف';
    if (normalizePhone(value) == null) {
      return 'رقم هاتف مصري غير صحيح)';
    }
    return null;
  }

  static const Set<String> _governorateCodes = {
    '01',
    '02',
    '03',
    '04',
    '11',
    '12',
    '13',
    '14',
    '15',
    '16',
    '17',
    '18',
    '19',
    '21',
    '22',
    '23',
    '24',
    '25',
    '26',
    '27',
    '28',
    '29',
    '31',
    '32',
    '33',
    '34',
    '35',
    '88',
  };

  static String normalizeId(String value) =>
      normalizeDigits(value).replaceAll(RegExp(r'[\s\-]'), '');

  static String? nationalId(String value) {
    if (value.trim().isEmpty) return 'ادخل الرقم القومي';
    final v = normalizeId(value);

    if (!RegExp(r'^\d{14}$').hasMatch(v)) {
      return 'الرقم القومي لازم يكون 14 رقم';
    }

    final century = v[0];
    if (century != '2' && century != '3') {
      return 'الرقم القومي غير صحيح';
    }
    final year = (century == '2' ? 1900 : 2000) + int.parse(v.substring(1, 3));
    final month = int.parse(v.substring(3, 5));
    final day = int.parse(v.substring(5, 7));

    final birth = DateTime(year, month, day);
    if (birth.year != year || birth.month != month || birth.day != day) {
      return 'تاريخ الميلاد داخل الرقم القومي غير صحيح';
    }
    final now = DateTime.now();
    if (birth.isAfter(now)) {
      return 'تاريخ الميلاد داخل الرقم القومي في المستقبل';
    }

    if (!_governorateCodes.contains(v.substring(7, 9))) {
      return 'كود المحافظة داخل الرقم القومي غير صحيح';
    }

    return null;
  }

  static bool isMaleId(String id) => int.parse(normalizeId(id)[12]).isOdd;

  static final RegExp _email = RegExp(
    r"^[A-Za-z0-9.!#$%&'*+/=?^_`{|}~-]+"
    r'@[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?'
    r'(?:\.[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?)*'
    r'\.[A-Za-z]{2,}$',
  );

  static String? email(String value) {
    final v = value.trim();
    if (v.isEmpty) return 'ادخل البريد الالكتروني';
    if (v.length > 254 || !_email.hasMatch(v)) {
      return 'بريد الكتروني غير صحيح';
    }
    final local = v.substring(0, v.indexOf('@'));
    if (local.length > 64 ||
        local.startsWith('.') ||
        local.endsWith('.') ||
        v.contains('..')) {
      return 'بريد الكتروني غير صحيح';
    }
    return null;
  }

  static Map<DataField, String> validateAll({
    required String arabicName,
    required String englishName,
    required String phoneNumber,
    required String idNumber,
    required String emailAddress,
    required Age age,
    required Gender gender,
    required AcademicDegree academicDegree,
    required College college,
    required Governorate governorate,
  }) {
    final errors = <DataField, String>{};

    void check(DataField field, String? error) {
      if (error != null) errors[field] = error;
    }

    check(DataField.arabicName, DataValidator.arabicName(arabicName));
    check(DataField.englishName, DataValidator.englishName(englishName));
    check(DataField.phoneNumber, phone(phoneNumber));
    check(DataField.idNumber, nationalId(idNumber));
    check(DataField.emailAddress, email(emailAddress));

    if (age == Age.none) errors[DataField.age] = 'اختار السن';
    if (gender == Gender.none) errors[DataField.gender] = 'اختار النوع';
    if (academicDegree == AcademicDegree.none) {
      errors[DataField.academicDegree] = 'اختار المؤهل الدراسي';
    }
    if (college == College.none) errors[DataField.college] = 'اختار الكلية';
    if (governorate == Governorate.none) {
      errors[DataField.governorate] = 'اختار المحافظة';
    }

    return errors;
  }
}
