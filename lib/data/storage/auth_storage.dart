import 'package:worksentry/data/storage/local_data.dart';
import 'package:worksentry/model/credential/login_response_model.dart';

/// Legacy alias / wrapper around [LocalData]
class AuthStorage {
  static Future<bool> saveUserData(LoginResponseModel user) =>
      LocalData.saveLoginData(user);

  static Future<LoginResponseModel?> getUserData() =>
      LocalData.getLoginData();

  static Future<bool> isLoggedIn() => LocalData.isLoggedIn();

  static Future<String?> getToken() => LocalData.getToken();

  static Future<bool> clearUserData() => LocalData.clearAllData();
}
