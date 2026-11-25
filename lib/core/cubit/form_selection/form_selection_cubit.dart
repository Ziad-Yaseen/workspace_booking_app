import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_booking/core/cubit/data/data_state.dart';
import 'package:workspace_booking/core/cubit/form_selection/form_selection.dart';

class FormSelectionCubit extends Cubit<FormSelection> {
  FormSelectionCubit() : super(const FormSelection());

  void setAge(Age? v) => emit(state.copyWith(age: v ?? Age.none));
  void setGender(Gender? v) => emit(state.copyWith(gender: v ?? Gender.none));
  void setDegree(AcademicDegree? v) =>
      emit(state.copyWith(degree: v ?? AcademicDegree.none));
  void setCollege(College? v) =>
      emit(state.copyWith(college: v ?? College.none));
  void setGovernorate(Governorate? v) =>
      emit(state.copyWith(governorate: v ?? Governorate.none));

  void fillFrom(UserData d) => emit(
    FormSelection(
      age: d.age,
      gender: d.gender,
      degree: d.academicDegree,
      college: d.college,
      governorate: d.governorate,
    ),
  );
}
