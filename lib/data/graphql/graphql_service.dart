import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_url.dart';

class GraphQLService extends GetConnect {
  static GraphQLService get instance => Get.isRegistered<GraphQLService>()
      ? Get.find<GraphQLService>()
      : Get.put(GraphQLService());

  @override
  void onInit() {
    httpClient.timeout = const Duration(seconds: 10);
    super.onInit();
  }

  /// Sends a GraphQL mutation/query request to the server with terminal logging.
  Future<Response> performMutation({
    required String query,
    Map<String, dynamic>? variables,
    Map<String, String>? headers,
  }) async {
    final Map<String, dynamic> body = {
      'query': query,
    };
    if (variables != null) {
      body['variables'] = variables;
    }

    final requestHeaders = headers ?? {'Content-Type': 'application/json'};

    // --- Terminal Debug Logging: REQUEST ---
    if (kDebugMode) {
      debugPrint('\n========================================');
      debugPrint('🚀 [GraphQL Request] URL: ${AppUrl.graphQlUrl}');
      debugPrint('📋 [Headers]: ${jsonEncode(requestHeaders)}');
      debugPrint('📝 [Query/Mutation]:\n$query');
      debugPrint('📦 [Variables]: ${jsonEncode(variables)}');
      debugPrint('========================================\n');
    }

    final response = await post(
      AppUrl.graphQlUrl,
      body,
      headers: requestHeaders,
    );

    // --- Terminal Debug Logging: RESPONSE ---
    if (kDebugMode) {
      debugPrint('\n========================================');
      debugPrint('📥 [GraphQL Response] Status Code: ${response.statusCode}');
      debugPrint('📄 [Response Status Text]: ${response.statusText}');
      debugPrint('📄 [Response Body]: ${response.bodyString ?? response.body}');
      debugPrint('========================================\n');
    }

    return response;
  }
}
