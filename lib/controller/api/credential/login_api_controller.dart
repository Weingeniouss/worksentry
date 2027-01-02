import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:worksentry/data/graphql/app_mutations.dart';
import 'package:worksentry/data/graphql/graphql_service.dart';
import 'package:worksentry/data/storage/local_data.dart';
import 'package:worksentry/model/credential/login_response_model.dart';
import 'package:worksentry/view/utils/app_string.dart';

class LoginApiController extends GetxController {
  static LoginApiController get instance => Get.isRegistered<LoginApiController>()
      ? Get.find<LoginApiController>()
      : Get.put(LoginApiController());

  final RxBool isApiLoading = false.obs;
  final Rx<LoginResponseModel?> currentUser = Rx<LoginResponseModel?>(null);

  /// Checks and restores saved user session from SharedPreferences
  Future<bool> loadSavedUser() async {
    final savedUser = await LocalData.getLoginData();
    if (savedUser != null && savedUser.token != null && savedUser.token!.isNotEmpty) {
      currentUser.value = savedUser;
      if (kDebugMode) {
        debugPrint('🔓 [LoginApiController] Restored logged in user session: ${savedUser.name} (${savedUser.email})');
      }
      return true;
    }
    return false;
  }

  /// Clears saved session in SharedPreferences and resets state
  Future<void> logout() async {
    await LocalData.clearAllData();
    currentUser.value = null;
  }

  /// Performs GraphQL `LoginUser` mutation call to the server
  Future<LoginResponseModel?> loginUser({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    isApiLoading.value = true;

    final variables = {
      'email': email.trim(),
      'password': password,
      'rememberMe': rememberMe,
      'tracker': null,
    };

    if (kDebugMode) {
      debugPrint('🔐 [LoginApiController] Passing Login Data to API:');
      debugPrint('   Email: ${email.trim()}');
      debugPrint('   RememberMe: $rememberMe');
    }

    try {
      final response = await GraphQLService.instance.performMutation(
        query: AppMutations.loginUser,
        variables: variables,
      );

      if (response.isOk && response.body != null) {
        final Map<String, dynamic> responseData = response.body is Map
            ? Map<String, dynamic>.from(response.body)
            : {};
        return _parseLoginResponse(responseData);
      } else {
        String serverError = response.statusText ?? 'Connection failed.';
        if (serverError.toLowerCase().contains('timed out') ||
            serverError.toLowerCase().contains('connection timeout')) {
          serverError =
              'Server connection timed out. Please check if your server at http://192.168.1.170:4400 is running and reachable.';
        }
        if (kDebugMode) {
          debugPrint('❌ [LoginApiController] API Error: $serverError (${response.statusCode})');
        }
        return LoginResponseModel(error: serverError);
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('❌ [LoginApiController] Exception occurred: $e');
      }
      return LoginResponseModel(
        error: 'Connection timed out. Please check server status & network connection.',
      );
    } finally {
      isApiLoading.value = false;
    }
  }

  /// Deserializes GraphQL response into [LoginResponseModel]
  LoginResponseModel? _parseLoginResponse(Map<String, dynamic> jsonResponse) {
    // 1. Check top-level GraphQL errors array
    if (jsonResponse.containsKey('errors') &&
        jsonResponse['errors'] is List &&
        (jsonResponse['errors'] as List).isNotEmpty) {
      final firstError = jsonResponse['errors'][0];
      final String errorMessage =
          firstError['message'] ?? AppString.invalidLoginCredentials;
      if (kDebugMode) {
        debugPrint('❌ [LoginApiController] GraphQL Error: $errorMessage');
      }
      return LoginResponseModel(error: errorMessage);
    }

    // 2. Check data.loginUser object
    final loginUserData = jsonResponse['data']?['loginUser'];

    if (loginUserData == null) {
      if (kDebugMode) {
        debugPrint('❌ [LoginApiController] loginUser data is null');
      }
      return LoginResponseModel(error: AppString.invalidLoginCredentials);
    }

    final LoginResponseModel result = LoginResponseModel.fromJson(
      Map<String, dynamic>.from(loginUserData),
    );

    // 3. Verify error field inside loginUser
    if (result.error != null && result.error!.isNotEmpty) {
      if (kDebugMode) {
        debugPrint('❌ [LoginApiController] loginUser error: ${result.error}');
      }
      return result;
    }

    // 4. Verify token presence
    if (result.token == null || result.token!.isEmpty) {
      if (kDebugMode) {
        debugPrint('❌ [LoginApiController] Token missing - Authentication failed.');
      }
      return LoginResponseModel(error: AppString.invalidLoginCredentials);
    }

    // Valid authentication! Save to SharedPreferences via LocalData
    currentUser.value = result;
    LocalData.saveLoginData(result);

    if (kDebugMode) {
      debugPrint('\n========================================');
      debugPrint('✅ [Login Successful] Authenticated User Details:');
      debugPrint('   ID: ${result.id}');
      debugPrint('   Name: ${result.name}');
      debugPrint('   Role: ${result.role}');
      debugPrint('   Email: ${result.email}');
      debugPrint('   Saved to SharedPreferences successfully!');
      debugPrint('========================================\n');
    }

    return result;
  }
}
