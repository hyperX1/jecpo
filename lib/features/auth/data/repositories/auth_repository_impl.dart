import 'package:jecpoapp/core/api/api_exception.dart';
import 'package:jecpoapp/core/cache/shared_prefence_storage.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/core/extensions/string_validator_extension.dart';
import 'package:jecpoapp/core/utils/enum_holder.dart';
import 'package:jecpoapp/features/auth/data/models/otp_model.dart';
import 'package:jecpoapp/features/auth/data/models/social_login_model.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';

import '../../../../../core/cache/hive_local_storage.dart';
import '../../../../../core/cache/secure_local_storage.dart';
import '../../../../../core/errors/exceptions.dart';
import '../../../../../core/errors/failures.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/usecase_params.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/login_model.dart';
import '../models/register_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _authRemoteDataSource;
  final AuthLocalDataSource _authLocalDataSource;
  final SecureLocalStorage _secureLocalStorage;
  final HiveLocalStorage _localStorage;
  const AuthRepositoryImpl(
    this._authRemoteDataSource,
    this._authLocalDataSource,
    this._secureLocalStorage,
    this._localStorage,
  );

  @override
  Future<AppResultState> login(LoginParams params) async {
    try {
      final model = LoginRequestModel(
        email: params.email,
        password: params.password,
      );

      final result = await _authRemoteDataSource.login(model);
      if (result is SuccessState) {
        UserModel userModel = result.value;
        if(userModel.isVerify == false){
          return AppResultState.error(Failure(message: userModel.email, errorCode: 403));
        }else{
          await LocalStorageHelper().saveApiToken(result.value.apiToken);
          await LocalStorageHelper().saveUser(result.value);
        }
      }

      return result;
    } on AuthException {
      return AppResultState.error(CredentialFailure());
    } on ServerException {
      return AppResultState.error(ServerFailure());
    }
  }
  @override
  Future<AppResultState> socialLogin(SocialLoginParams params) async {
    try {
      final model = SocialLoginModel(
        email: params.email,
        name: params.name,
        providerId: params.providerId,
        providerName: params.providerName
      );

      final result = await _authRemoteDataSource.socialLogin(model);
      if (result is SuccessState) {
        UserModel userModel = result.value;
        if(userModel.isVerify == false){
          return AppResultState.error(Failure(message: userModel.email, errorCode: 403));
        }else{
          await LocalStorageHelper().saveApiToken(result.value.apiToken);
          await LocalStorageHelper().saveUser(result.value);
        }
      }

      return result;
    } on AuthException {
      return AppResultState.error(CredentialFailure());
    } on ServerException {
      return AppResultState.error(ServerFailure());
    }
  }

  @override
  Future<AppResultState> verifyOtp(OtpParams params) async {
    try {
      if (params.otp.length != 6) {
        return AppResultState.error(
            Failure(message: "OTP should be six digit."));
      }
      final model = OtpModel(email: params.email, otp: params.otp);
      final AppResultState result =
          await _authRemoteDataSource.verifyOtp(model);

      if (result is SuccessState) {
        await LocalStorageHelper().saveUser(result.value);
      }

      return result;
    } on ApiException catch (e) {
      return AppResultState.error(Failure(message: e.message));
    } catch (e) {
      return AppResultState.error(Failure(message: e.toString()));
    }
  }

  @override
  Future<AppResultState> forgotPassword(String email) async {
    try {
      final AppResultState result =
          await _authRemoteDataSource.forgotPassword(email);

      return result;
    } on ApiException catch (e) {
      return AppResultState.error(Failure(message: e.message));
    } catch (e) {
      return AppResultState.error(Failure(message: e.toString()));
    }
  }

  @override
  Future<AppResultState> resetPassword(ResetPasswordParams params) async {
    try {
      if (!params.password.isPasswordValid) {
        return AppResultState.error(InvalidPasswordFailure());
      }
      final result = await _authRemoteDataSource.resetPassword(params);
      return result;
    } on AuthException {
      return AppResultState.error(CredentialFailure());
    } on ServerException {
      return AppResultState.error(ServerFailure());
    }
  }

  @override
  Future<AppResultState> changePassword(String password,String currentPassword) async {
    try {
      final AppResultState result =
          await _authRemoteDataSource.changePassword(password,currentPassword);
      return result;
    } on ApiException catch (e) {
      return AppResultState.error(Failure(message: e.message));
    } catch (e) {
      return AppResultState.error(Failure(message: e.toString()));
    }
  }

  @override
  Future<AppResultState> logout() async {
    try {
      final result = await _authRemoteDataSource.logout();

      await LocalStorageHelper().removeApiToken();
      await LocalStorageHelper().removeUser();
      await LocalStorageHelper().removeUserType();

      return AppResultState.success("logout success");
      // return AppResultState.success(result);
    } on ServerException {
      return AppResultState.error(ServerFailure());
    }
  }

  @override
  Future<AppResultState> register(RegisterParams params) async {
    try {
      final model = RegisterRequestModel(
        firstName: params.firstName,
        lastName: params.lastName,
        countryCode: params.countryCode,
        phone: params.phone,
        email: params.email,
        username: params.username,
        password: params.password,
        confirmPassword: params.confirmPassword,
        userType: params.userType,
      );

      final AppResultState result = await _authRemoteDataSource.register(model);
      // if(result is SuccessState){
      //   await _secureLocalStorage.save(key: "api_token", value: result.value.apiToken);
      //   await _localStorage.save(key: "user", value: result.value, boxName: "cache");
      // }
      return result;
      // if (result is ErrorState) {
      //   return AppResultState.error(result.failure);
      // } else if (result is SuccessState) {
      //   return result.value;
      // }
      //
      // return AppResultState.success(result);
    } on DuplicateEmailException {
      // return AppResultState.error(DuplicateEmailFailure());
      return AppResultState.error(DuplicateEmailFailure());
    } on ServerException {
      // return AppResultState.error(ServerFailure());
      return AppResultState.error(ServerFailure());
    }
  }

  @override
  Future<AppResultState> checkSignInStatus() async {
    try {
      final result = await _authLocalDataSource.checkSignInStatus();

      return AppResultState.success(result);
    } on CacheException {
      return AppResultState.error(Failure(message: "CacheException"));
    } on ApiException catch (error) {
      return AppResultState.error(Failure(message: error.message));
    }
  }

  @override
  Future<AppResultState> checkUserType() async {
    try {
      final result = await _authLocalDataSource.checkUserType();

      return AppResultState.success(result);
    } on CacheException {
      return AppResultState.error(CacheFailure());
    }
  }

  @override
  Future<AppResultState> selectUserType(UserType userType) async {
    try {
      await LocalStorageHelper().saveUserType(userType);

      return AppResultState.success(userType);
    } on CacheException {
      return AppResultState.error(CacheFailure());
    }
  }

  @override
  Future<AppResultState> resendOtp(String email) async {
    try {
      final AppResultState result =
          await _authRemoteDataSource.resendOtp(email);

      return result;
    } on ApiException catch (e) {
      return AppResultState.error(Failure(message: e.message));
    } catch (e) {
      return AppResultState.error(Failure(message: e.toString()));
    }
  }
}
