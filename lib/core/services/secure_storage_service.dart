import 'package:workspace_booking/core/cubit/data/data_state.dart';
import 'package:workspace_booking/core/helpers/secure_storage_helper.dart';

class SecureStorageService {
  final SecureStorageHelper _helper;
  SecureStorageService({SecureStorageHelper? helper})
    : _helper = helper ?? SecureStorageHelper();
  Future<UserData?> readData() => _helper.readData();
  Future<void> saveData(UserData data) => _helper.saveData(data);
  Future<void> clearData() => _helper.clearData();
}
