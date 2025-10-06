import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:task_manager_getx/data/services/auth_controller.dart';
import 'package:task_manager_getx/data/utils/api_confi.dart';
import 'package:task_manager_getx/features/auth_services.dart';
import 'package:task_manager_getx/features/models/user_model.dart';
import 'package:task_manager_getx/routes/app_routes.dart';

class SignInController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLoading = false;

  Future<void> signIn() async {
    isLoading = true;
    Map<String, dynamic> jsonBody = {
      'email': emailController.text.trim(),
      'password': passwordController.text,
    };

    final NetWorkResponse response = await AuthServices.postRequest(
      url: ApiConfi.loginUrl,
      jsonBody: jsonBody,
    );
    if (response.isSuccessfull) {
      UserModel userModel = UserModel.fromJson(response.jsonBody!['data']);
      await AuthController.saveUserData(token: response.jsonBody!['token'], user: userModel);
      Get.offAllNamed(AppRoutes.homePage);
    } else {
      Get.snackbar('Login Failed', response.jsonBody!['data']);
    }
    isLoading = false;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
