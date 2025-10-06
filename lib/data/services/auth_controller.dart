import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager_getx/features/models/user_model.dart';

class AuthController {
  static const String _userToken = 'user-token';
  static const String _userModel = 'user-model';

  static String? accessToken;
  static UserModel? userModel;

  // Save User Data
  static Future<void> saveUserData({
    required String token,
    required UserModel user,
  }) async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    sharedPreferences.remove(_userToken);
    sharedPreferences.remove(_userModel);
    accessToken = null;
    userModel = null;
    userModel = user;
    accessToken = token;
    await sharedPreferences.setString(_userToken, token);
    await sharedPreferences.setString(_userModel, jsonEncode(user.toJson()));
  }

  // Load User Data
  static Future<void> loadUserData() async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    accessToken = sharedPreferences.getString(_userToken);

    final jsonUserModel = sharedPreferences.getString(_userModel);
    if (jsonUserModel != null) {
      userModel = UserModel.fromJson(jsonDecode(jsonUserModel));
    } else {
      userModel = null;
    }
  }

  // Clear User Data
  static Future<void> clearUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.remove(_userModel);
    await sharedPreferences.remove(_userToken);

    accessToken = null;
    userModel = null;
  }
}
