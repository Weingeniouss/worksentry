import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:worksentry/model/credential/login_response_model.dart';

/// Centralized SharedPreferences local data storage manager
class LocalData {
  // Storage Keys
  static const String keyLoginUserData = 'login_user_data';
  static const String keyAuthToken = 'auth_token';
  static const String keyRefreshToken = 'refresh_token';
  static const String keyUserId = 'user_id';
  static const String keyUserName = 'user_name';
  static const String keyUserEmail = 'user_email';
  static const String keyUserRole = 'user_role';
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyRememberMe = 'remember_me';

  /// Saves the complete login response user data and extracted fields into SharedPreferences
  static Future<bool> saveLoginData(LoginResponseModel user) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Store complete serialized user JSON model
      final String userJson = jsonEncode(user.toJson());
      await prefs.setString(keyLoginUserData, userJson);

      // Store individual token and user profile fields
      if (user.token != null && user.token!.isNotEmpty) {
        await prefs.setString(keyAuthToken, user.token!);
        await prefs.setBool(keyIsLoggedIn, true);
      }
      if (user.refreshToken != null) {
        await prefs.setString(keyRefreshToken, user.refreshToken!);
      }
      if (user.id != null) {
        await prefs.setString(keyUserId, user.id!);
      }
      if (user.name != null) {
        await prefs.setString(keyUserName, user.name!);
      }
      if (user.email != null) {
        await prefs.setString(keyUserEmail, user.email!);
      }
      if (user.role != null) {
        await prefs.setString(keyUserRole, user.role!);
      }

      if (kDebugMode) {
        debugPrint(
          '💾 [LocalData] Login data stored successfully in SharedPreferences:',
        );
        debugPrint('   User: ${user.name} (${user.email})');
        debugPrint('   Role: ${user.role}');
        debugPrint(
          '   Token: ${user.token != null && user.token!.length > 15 ? user.token!.substring(0, 15) : user.token}...',
        );
      }
      return true;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('❌ [LocalData] Error saving login data: $e');
      }
      return false;
    }
  }

  /// Retrieves stored [LoginResponseModel] from SharedPreferences
  static Future<LoginResponseModel?> getLoginData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? jsonString = prefs.getString(keyLoginUserData);
      if (jsonString != null && jsonString.isNotEmpty) {
        final Map<String, dynamic> userMap = jsonDecode(jsonString);
        return LoginResponseModel.fromJson(userMap);
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('❌ [LocalData] Error reading login data: $e');
      }
    }
    return null;
  }

  /// Checks if user is logged in with a valid saved auth token
  static Future<bool> isLoggedIn() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final bool loggedIn = prefs.getBool(keyIsLoggedIn) ?? false;
      final String? token = prefs.getString(keyAuthToken);
      return loggedIn && token != null && token.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  /// Gets saved authentication token
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyAuthToken);
  }

  /// Gets saved refresh token
  static Future<String?> getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyRefreshToken);
  }

  /// Gets saved user ID
  static Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyUserId);
  }

  /// Gets saved user name
  static Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyUserName);
  }

  /// Gets saved user email
  static Future<String?> getUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyUserEmail);
  }

  /// Gets saved user role
  static Future<String?> getUserRole() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyUserRole);
  }

  /// Saves remember me status
  static Future<void> setRememberMe(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(keyRememberMe, value);
  }

  /// Gets remember me status
  static Future<bool> getRememberMe() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyRememberMe) ?? false;
  }

  /// Clears all stored session and user data from SharedPreferences (Logout)
  static Future<bool> clearAllData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(keyLoginUserData);
      await prefs.remove(keyAuthToken);
      await prefs.remove(keyRefreshToken);
      await prefs.remove(keyUserId);
      await prefs.remove(keyUserName);
      await prefs.remove(keyUserEmail);
      await prefs.remove(keyUserRole);
      await prefs.remove(keyIsLoggedIn);
      if (kDebugMode) {
        debugPrint(
          '🗑️ [LocalData] All SharedPreferences user data cleared successfully.',
        );
      }
      return true;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('❌ [LocalData] Error clearing local data: $e');
      }
      return false;
    }
  }
}
