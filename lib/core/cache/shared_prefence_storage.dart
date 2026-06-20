import 'package:jecpoapp/core/utils/enum_holder.dart';
import 'package:jecpoapp/core/utils/logger.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageHelper {
  static final LocalStorageHelper _instance = LocalStorageHelper._internal();

  LocalStorageHelper._internal();

  factory LocalStorageHelper() {
    return _instance;
  }

  Future<void> saveUser(UserModel user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      print('user saved: ${user.encodeJson()}');
      prefs.setString("user", user.encodeJson());
    } catch (error) {
      logger.e(error);
    }
  }

  Future<UserModel?> retrieveUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userString = prefs.getString("user");
      print('user retrieved: $userString');
      if (userString != null) {
        final UserModel u = UserModel.decodeJson(userString);
        return u;
      } else {
        return null;
      }
    } catch (error) {
      logger.e(error);
      return null;
    }
  }

  Future<void> saveUserType(UserType userType) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      prefs.setString("user_type", userType.name);
    } catch (error) {
      logger.e(error);
    }
  }

  Future<UserType> retrieveUserType() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userType = prefs.getString("user_type");
      if (userType != null) {
        if (userType == UserType.seller.name) {
          return UserType.seller;
        } else if (userType == UserType.buyer.name) {
          return UserType.buyer;
        }
      }
    } catch (error) {
      logger.e(error);
    }

    return UserType.none;
  }

  Future<void> removeUserType() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      prefs.remove("user_type");
    } catch (error) {
      logger.e(error);
    }
  }

  Future<void> saveApiToken(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      prefs.setString("api_token", token);
    } catch (error) {
      logger.e(error);
    }
  }

  Future<String?> retrieveApiToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final apiToken = prefs.getString("api_token");
      if (apiToken != null) {
        return apiToken;
      } else {
        return null;
      }
    } catch (error) {
      logger.e(error);
    }
  }

  Future<void> removeApiToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      prefs.remove("api_token");
    } catch (error) {
      logger.e(error);
    }
  }

  Future<void> removeUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      prefs.remove("user");
    } catch (error) {
      logger.e(error);
    }
  }

  Future<void> saveFCM(String accessToken) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('fcm', accessToken);
  }

  Future<String?> retrieveFCM() async {
    final prefs = await SharedPreferences.getInstance();
    final fcm = prefs.getString("fcm");
    if (fcm != null) {
      return fcm;
    } else {
      return null;
    }
  }

  Future<void> setIsFirstLaunchToYes() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('is_first', 1);
  }

  Future<int?> getIsFirstLaunch() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getInt("is_first");
    return value;
  }
}
