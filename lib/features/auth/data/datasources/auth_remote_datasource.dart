import 'package:dio/dio.dart';
import 'package:jecpoapp/core/api/api_exception.dart';
import 'package:jecpoapp/core/api/api_helper.dart';
import 'package:jecpoapp/core/api/network_status_constants.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/core/constants/AppConstants.dart';
import 'package:jecpoapp/core/utils/app_utils.dart';
import 'package:jecpoapp/features/auth/data/models/otp_model.dart';
import 'package:jecpoapp/features/auth/data/models/social_login_model.dart';
import 'package:jecpoapp/features/auth/domain/usecases/usecase_params.dart';

import '../../../../../core/api/api_url.dart';
import '../../../../../core/errors/exceptions.dart';
import '../../../../../core/utils/logger.dart';
import '../models/login_model.dart';
import '../models/register_model.dart';
import '../models/user_model.dart';

sealed class AuthRemoteDataSource {
  final ApiHelper _helper = ApiHelper(Dio());

  Future<AppResultState> login(LoginRequestModel model);
  Future<AppResultState> verifyOtp(OtpModel model);
  Future<void> logout();
  Future<AppResultState> register(RegisterRequestModel model);
  Future<AppResultState> forgotPassword(String email);
  Future<AppResultState> resetPassword(ResetPasswordParams params);
  Future<AppResultState> changePassword(String password, String currentPassword);
  Future<AppResultState> resendOtp(String email);
  Future<AppResultState> socialLogin(SocialLoginModel model);


}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<AppResultState> login(LoginRequestModel model) async {
    try {
      //TODO Uncomment this For Alpha app
      // final result = UserModel(
      //     email: model.email,
      //     password: model.password,
      //     isOtpVerified: true,
      //     apiToken: '1234');
      // return AppResultState.success(result);

      // TODO Uncomment this For BETA app
        final deviceID = await Util.getDeviceID();
      final fcmToken = Util.getFcmToken();
      final deviceType = Util.getDeviceType();

      final response =   await _helper.execute(
        method: Method.post,
        url: ApiUrl.login,
        data: {
          'password': model.password,
          'fcm_token': fcmToken,
          'device_id': deviceID,
          'device_type': deviceType,
          'email': model.email
        },
      );
      if(response.status == NetworkStatusConstants.STATUS_CODE_OK){
        UserModel userModel = UserModel.fromJson(response.data);
        userModel.apiToken = response.token;
        AppConstants.TOKEN =  userModel.apiToken ?? '';
        return AppResultState.success(userModel);
      }else{
        return AppResultState.error(Failure(message: response.message, errorCode: response.status));
      }
    } on ApiException catch (e) {
      return AppResultState.error(Failure(message: e.message));
    } catch (e) {
      return AppResultState.error(Failure(message: e.toString()));
    }
  }

  @override
  Future<AppResultState> socialLogin(SocialLoginModel model) async {
    try {
      //TODO Uncomment this For Alpha app
      // final result = UserModel(
      //     email: model.email,
      //     password: model.password,
      //     isOtpVerified: true,
      //     apiToken: '1234');
      // return AppResultState.success(result);

      // TODO Uncomment this For BETA app
      final fcmToken = Util.getFcmToken();

      final response =   await _helper.execute(
        method: Method.post,
        url: ApiUrl.social_login,
        data: {
          'id' : model.providerId,
          'email' : model.email,
          'name' : model.name,
          'type' : model.providerName,
          'fcm_token': fcmToken,
        },
      );
      if(response.status == NetworkStatusConstants.STATUS_CODE_OK){
        UserModel userModel = UserModel.fromJson(response.data);
        userModel.apiToken = response.token;
        AppConstants.TOKEN =  userModel.apiToken ?? '';
        return AppResultState.success(userModel);
      }else{
        return AppResultState.error(Failure(message: response.message, errorCode: response.status));
      }
    } on ApiException catch (e) {
      return AppResultState.error(Failure(message: e.message));
    } catch (e) {
      return AppResultState.error(Failure(message: e.toString()));
    }
  }

  @override
  Future<AppResultState> verifyOtp(OtpModel model) async {
    try {
      final response = await _helper.execute(
        method: Method.post,
        url: ApiUrl.verify_otp,
        headerWithAuth: true,
        data: {
          'code': model.otp,
        },
      );
      if (response.status == NetworkStatusConstants.STATUS_CODE_OK) {
        UserModel userModel = UserModel.fromJson(response.data);
        userModel.apiToken = response.token;
        AppConstants.TOKEN = userModel.apiToken ?? '';
        return AppResultState.success(userModel);
      } else {
        return AppResultState.error(
            Failure(message: response.message, errorCode: response.status));
      }
    } on ApiException catch (e) {
      return AppResultState.error(Failure(message: e.message));
    } catch (e) {
      return AppResultState.error(Failure(message: e.toString()));
    }
  }

  @override
  Future<void> logout() async {
    try {
      await Future.delayed(const Duration(seconds: 1));
      return;
    } catch (e) {
      logger.e(e);
      throw ServerException();
    }
  }

  @override
  Future<AppResultState> register(RegisterRequestModel model) async {
    try {
      //TODO Uncomment for Alpha
      // final result = UserModel(email: model.email, apiToken: '1234');
      // return AppResultState.success(result);

      //TODO Uncomment FOR BETA DEV
      final deviceID = await Util.getDeviceID();
      final fcmToken = Util.getFcmToken();
      final deviceType = Util.getDeviceType();

      final response =   await _helper.execute(
        method: Method.post,
        url: ApiUrl.register,
        data: {
          'first_name': model.firstName,
          'last_name': model.lastName,
          'email': model.email,
          'phone': '${model.countryCode}${model.phone}',
          'password': model.password,
          'fcm_token': fcmToken,
          'device_id': deviceID,
          'device_type': deviceType,
        },
      );
      if(response.status == NetworkStatusConstants.STATUS_CODE_OK){
        UserModel userModel = UserModel.fromJson(response.data);
        userModel.apiToken = response.token;
        AppConstants.TOKEN =  userModel.apiToken ?? '';
        return AppResultState.success(userModel);
      }else{
        return AppResultState.error(Failure(message: response.message, errorCode: response.status));
      }
    } on ApiException catch (e) {
      return AppResultState.error(Failure(message: e.message));
    } catch (e) {
      return AppResultState.error(Failure(message: e.toString()));
    }
  }

  @override
  Future<AppResultState> forgotPassword(String email) async {
    print('forgotPassword email: $email');
    try {
      final response = await _helper.execute(
        method: Method.post,
        url: ApiUrl.forgot_password,
        headerWithAuth: false,
        data: {
          'phone': email,
        },
      );
      if (response.status == NetworkStatusConstants.STATUS_CODE_OK) {
        AppConstants.TOKEN = response.token ?? '';
        return AppResultState.success(response.message);
      } else {
        return AppResultState.error(
            Failure(message: response.message, errorCode: response.status));
      }
    } on ApiException catch (e) {
      return AppResultState.error(Failure(message: e.message));
    } catch (e) {
      return AppResultState.error(Failure(message: e.toString()));
    }
  }

  @override
  Future<AppResultState> resetPassword(ResetPasswordParams params) async {
    try {
      final response = await _helper.execute(
        method: Method.post,
        url: ApiUrl.change_password,
        headerWithAuth: true,
        data: {'password': params.password, 'old_password': params.password, 'is_forgot': params.isForgot},
      );
      if (response.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success(response.message);
      } else {
        return AppResultState.error(
            Failure(message: response.message, errorCode: response.status));
      }
    } on ApiException catch (e) {
      return AppResultState.error(Failure(message: e.message));
    } catch (e) {
      return AppResultState.error(Failure(message: e.toString()));
    }
  }

  @override
  Future<AppResultState> changePassword(String password, String currentPassword) async {
    try {
      final response = await _helper.execute(
        method: Method.post,
        url: ApiUrl.change_password,
        headerWithAuth: true,
        data: {'password': password, 'old_password': currentPassword, 'is_forgot': 0},
      );
      if (response.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success(response.message);
      } else {
        return AppResultState.error(
            Failure(message: response.message, errorCode: response.status));
      }
    } on ApiException catch (e) {
      return AppResultState.error(Failure(message: e.message));
    } catch (e) {
      return AppResultState.error(Failure(message: e.toString()));
    }
  }

  @override
  Future<AppResultState> resendOtp(String email) async {
    try {
      final response = await _helper.execute(
        method: Method.get,
        url: ApiUrl.resend_otp,
        headerWithAuth: true,
        data: null,
      );
      if (response.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success(response.message);
      } else {
        return AppResultState.error(
            Failure(message: response.message, errorCode: response.status));
      }
    } on ApiException catch (e) {
      return AppResultState.error(Failure(message: e.message));
    } catch (e) {
      return AppResultState.error(Failure(message: e.toString()));
    }
  }


  @override
  // TODO: implement _helper
  ApiHelper get _helper => ApiHelper(Dio());


}
