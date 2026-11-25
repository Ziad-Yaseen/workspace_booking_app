import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_booking/core/services/secure_storage_service.dart';
import 'package:workspace_booking/core/validate/data_validator.dart';

import 'data_state.dart';

class DataCubit extends Cubit<DataState> {
  final SecureStorageService _storage;

  DataCubit(this._storage) : super(const DataLoading());

  Future<void> loadData() async {
    emit(const DataLoading());
    final UserData? data = await _storage.readData();
    emit(data == null ? const DataEmpty() : DataLoaded(data));
  }

  Future<bool> saveData({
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
  }) async {
    final errors = DataValidator.validateAll(
      arabicName: arabicName,
      englishName: englishName,
      phoneNumber: phoneNumber,
      idNumber: idNumber,
      emailAddress: emailAddress,
      age: age,
      gender: gender,
      academicDegree: academicDegree,
      college: college,
      governorate: governorate,
    );

    if (errors.isNotEmpty) {
      emit(DataInvalid(errors));
      return false;
    }

    final data = UserData(
      arabicName: DataValidator.cleanName(arabicName),
      englishName: DataValidator.cleanName(englishName),
      phoneNumber: DataValidator.normalizePhone(phoneNumber)!,
      idNumber: DataValidator.normalizeId(idNumber),
      emailAddress: emailAddress.trim().toLowerCase(),
      age: age,
      gender: gender,
      academicDegree: academicDegree,
      college: college,
      governorate: governorate,
    );

    await _storage.saveData(data);
    emit(DataLoaded(data));
    return true;
  }

  void clearError(DataField field) {
    final s = state;
    if (s is! DataInvalid || !s.errors.containsKey(field)) return;
    emit(DataInvalid(Map.of(s.errors)..remove(field)));
  }

  void clearData() {}
}
