import 'package:equatable/equatable.dart';
import 'package:workspace_booking/core/cubit/data/data_state.dart';

class FormSelection extends Equatable {
  final Age age;
  final Gender gender;
  final AcademicDegree degree;
  final College college;
  final Governorate governorate;

  const FormSelection({
    this.age = Age.none,
    this.gender = Gender.none,
    this.degree = AcademicDegree.none,
    this.college = College.none,
    this.governorate = Governorate.none,
  });

  FormSelection copyWith({
    Age? age,
    Gender? gender,
    AcademicDegree? degree,
    College? college,
    Governorate? governorate,
  }) => FormSelection(
    age: age ?? this.age,
    gender: gender ?? this.gender,
    degree: degree ?? this.degree,
    college: college ?? this.college,
    governorate: governorate ?? this.governorate,
  );

  @override
  List<Object?> get props => [age, gender, degree, college, governorate];
}
