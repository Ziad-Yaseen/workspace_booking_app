import 'package:equatable/equatable.dart';
import 'package:workspace_booking/core/constants/constants.dart';

enum Age {
  none,
  from16to18,
  from18to25,
  from25to35,
  from35to45,
  over45;

  String get label => this == none ? '' : Options.ages[index - 1];
}

enum Gender {
  none,
  male,
  female;

  String get label => this == none ? '' : Options.genders[index - 1];
}

enum AcademicDegree {
  none,
  student,
  bachelor,
  master;

  String get label => this == none ? '' : Options.degrees[index - 1];
}

enum Governorate {
  none,
  cairo,
  giza,
  alexandria,
  dakahlia,
  beheira,
  sharqia,
  gharbia,
  kafrElSheikh,
  qena,
  monufia,
  qalyubia,
  luxor,
  ismailia,
  assiut,
  redSea,
  newValley,
  sohag,
  southSinai,
  portSaid,
  minya,
  suez,
  faiyum,
  northSinai,
  damietta,
  matrouh;

  String get label => this == none ? '' : Options.governorates[index - 1];
}

enum College {
  none,
  college1,
  college2,
  college3,
  college4,
  college5,
  college6,
  college7,
  college8,
  college9,
  college10,
  college11,
  college12,
  college13,
  college14,
  college15,
  college16,
  college17,
  college18,
  college19,
  college20,
  college21,
  college22,
  college23,
  college24,
  college25,
  college26,
  college27,
  college28,
  college29,
  college30,
  college31,
  college32,
  college33,
  college34,
  college35,
  college36,
  college37,
  college38,
  college39,
  college40,
  college41,
  college42,
  college43,
  college44,
  college45,
  college46,
  college47,
  college48,
  college49,
  college50,
  college51,
  college52,
  college53,
  college54,
  college55,
  college56,
  college57,
  college58,
  college59,
  college60,
  college61;

  String get label => this == none ? '' : Options.colleges[index - 1];
}

enum DataField {
  arabicName,
  englishName,
  phoneNumber,
  idNumber,
  emailAddress,
  age,
  gender,
  academicDegree,
  college,
  governorate,
}

class UserData extends Equatable {
  final String arabicName;
  final String englishName;
  final String phoneNumber;
  final String idNumber;
  final String emailAddress;
  final Age age;
  final Gender gender;
  final AcademicDegree academicDegree;
  final College college;
  final Governorate governorate;

  const UserData({
    required this.arabicName,
    required this.englishName,
    required this.phoneNumber,
    required this.idNumber,
    required this.emailAddress,
    this.age = Age.none,
    this.gender = Gender.none,
    this.academicDegree = AcademicDegree.none,
    this.college = College.none,
    this.governorate = Governorate.none,
  });

  Map<String, dynamic> toJson() => {
    'arabicName': arabicName,
    'englishName': englishName,
    'phoneNumber': phoneNumber,
    'idNumber': idNumber,
    'emailAddress': emailAddress,
    'age': age.name,
    'gender': gender.name,
    'academicDegree': academicDegree.name,
    'college': college.name,
    'governorate': governorate.name,
  };

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
    arabicName: json['arabicName'] as String,
    englishName: json['englishName'] as String,
    phoneNumber: json['phoneNumber'] as String,
    idNumber: json['idNumber'] as String,
    emailAddress: json['emailAddress'] as String,
    age: Age.values.asNameMap()[json['age']] ?? Age.none,
    gender: Gender.values.asNameMap()[json['gender']] ?? Gender.none,
    academicDegree:
        AcademicDegree.values.asNameMap()[json['academicDegree']] ??
        AcademicDegree.none,
    college: College.values.asNameMap()[json['college']] ?? College.none,
    governorate:
        Governorate.values.asNameMap()[json['governorate']] ?? Governorate.none,
  );

  @override
  List<Object?> get props => [
    arabicName,
    englishName,
    phoneNumber,
    idNumber,
    emailAddress,
    age,
    gender,
    academicDegree,
    college,
    governorate,
  ];
}

sealed class DataState extends Equatable {
  const DataState();

  @override
  List<Object?> get props => [];
}

class DataLoading extends DataState {
  const DataLoading();
}

class DataEmpty extends DataState {
  const DataEmpty();
}

class DataLoaded extends DataState {
  final UserData data;
  const DataLoaded(this.data);

  @override
  List<Object?> get props => [data];
}

class DataInvalid extends DataState {
  final Map<DataField, String> errors;
  const DataInvalid(this.errors);

  String? errorOf(DataField field) => errors[field];

  @override
  List<Object?> get props => [errors];
}
