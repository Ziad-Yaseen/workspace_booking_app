class UserProfile {
  const UserProfile({
    required this.nameAr,
    required this.nameEn,
    required this.phone,
    required this.studentId,
    required this.email,
    required this.age,
    required this.gender,
    required this.degree,
    required this.college,
    required this.governorate,
  });

  final String nameAr;
  final String nameEn;
  final String phone;
  final String studentId;
  final String email;
  final String age;
  final String gender;
  final String degree;
  final String college;
  final String governorate;

  Map<String, String> toJson() => {
    'nameAr': nameAr,
    'nameEn': nameEn,
    'phone': phone,
    'studentId': studentId,
    'email': email,
    'age': age,
    'gender': gender,
    'degree': degree,
    'college': college,
    'governorate': governorate,
  };

  factory UserProfile.fromJson(Map<String, dynamic> j) => UserProfile(
    nameAr: j['nameAr'] as String,
    nameEn: j['nameEn'] as String,
    phone: j['phone'] as String,
    studentId: j['studentId'] as String,
    email: j['email'] as String,
    age: j['age'] as String,
    gender: j['gender'] as String,
    degree: j['degree'] as String,
    college: j['college'] as String,
    governorate: j['governorate'] as String,
  );
}
