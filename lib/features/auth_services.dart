import 'dart:convert';
import 'package:http/http.dart';
import 'package:task_manager_getx/data/services/auth_controller.dart';

class AuthServices {
  static String? userValidToken;

  static Future<NetWorkResponse> postRequest({
    required String url,
    required Map<String, dynamic> jsonBody,
  }) async {
    final response = await post(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        'token': AuthController.accessToken ?? '',
      },
      body: jsonEncode(jsonBody),
    );

    if (response.statusCode == 200) {
      return NetWorkResponse(
        statusCode: response.statusCode,
        jsonBody: jsonDecode(response.body),
        isSuccessfull: true,
        isAuthorized: true,
      );
    } else {
      return NetWorkResponse(
        statusCode: response.statusCode,
        jsonBody: jsonDecode(response.body),
        isSuccessfull: false,
        isAuthorized: false,
      );
    }
  }

  static Future<NetWorkResponse> getRequest({
    required String requestUrl,
    required String? storedUserToken,
  }) async {
    final Response response = await get(
      Uri.parse(requestUrl),
      headers: {
        'Content-Type': 'application/json',
        'token': storedUserToken ?? '',
      },
    );
    if (response.statusCode == 200) {
      return NetWorkResponse(
        statusCode: response.statusCode,
        jsonBody: jsonDecode(response.body),
        isSuccessfull: true,
        isAuthorized: true,
      );
    } else {
      return NetWorkResponse(
        statusCode: response.statusCode,
        isSuccessfull: false,
        isAuthorized: false,
      );
    }
  }
}

class NetWorkResponse {
  final int statusCode;
  final Map<String, dynamic>? jsonBody;
  final String? errorMessage;
  final bool isSuccessfull;
  final bool isAuthorized;

  NetWorkResponse({
    required this.statusCode,
    this.jsonBody,
    this.errorMessage,
    required this.isSuccessfull,
    required this.isAuthorized,
  });
}
