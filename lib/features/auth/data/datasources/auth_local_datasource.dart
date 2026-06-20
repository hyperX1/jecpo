import 'package:jecpoapp/core/cache/shared_prefence_storage.dart';
import 'package:jecpoapp/core/utils/enum_holder.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';

import '../../../../../core/cache/hive_local_storage.dart';
import '../../../../../core/cache/secure_local_storage.dart';
import '../../../../../core/errors/exceptions.dart';
import '../../../../../core/utils/logger.dart';

sealed class AuthLocalDataSource {
  Future<UserModel> checkSignInStatus();
  Future<UserType> checkUserType();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SecureLocalStorage _secureLocalStorage;
  final HiveLocalStorage _localStorage;
  const AuthLocalDataSourceImpl(
    this._secureLocalStorage,
    this._localStorage,
  );

  @override
  Future<UserModel> checkSignInStatus() async {
    try {
      final apiToken = await LocalStorageHelper().retrieveApiToken();
      final result = await LocalStorageHelper().retrieveUser();
      if (result != null && apiToken != null) {
        return result;
      }

      throw CacheException();
    } catch (e) {
      logger.e(e);
      throw CacheException();
    }
  }

  @override
  Future<UserType> checkUserType() async {
    try {
      final userType = await LocalStorageHelper().retrieveUserType();
      return userType;

      throw CacheException();
    } catch (e) {
      logger.e(e);
      throw CacheException();
    }
  }
}
