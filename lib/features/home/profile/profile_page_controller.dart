import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:task_manager_getx/data/services/auth_controller.dart';
import 'package:task_manager_getx/data/utils/api_confi.dart';
import 'package:task_manager_getx/features/auth_services.dart';
import 'package:task_manager_getx/features/models/user_model.dart';

final UserModel? userModel = AuthController.userModel;

class ProfilePageController extends GetxController {
  late final TextEditingController firstNameTextEditingController =
      TextEditingController(text: userModel!.firstName);
  late final TextEditingController lastNameTextEditingController =
      TextEditingController(text: userModel!.lastName);
  late final TextEditingController emailTextEditingController =
      TextEditingController(text: userModel!.email);
  late final TextEditingController mobileTextEditingController =
      TextEditingController(text: userModel!.mobile);
  late final TextEditingController passwordTextEditingController =
      TextEditingController(text: userModel!.password);

  void updateUserModel() async {
    final UserModel userModel = UserModel(
      email: emailTextEditingController.text.trim(),
      firstName: firstNameTextEditingController.text.trim(),
      lastName: lastNameTextEditingController.text.trim(),
      mobile: mobileTextEditingController.text.trim(),
    );
    final NetWorkResponse response = await AuthServices.postRequest(
      url: ApiConfi.profileUpdateUrl,
      jsonBody: userModel.toJson(),
    );
    if (response.isAuthorized && response.isSuccessfull) {
      Get.snackbar('Succesfull', 'Profile update was successfull');
    } else {
      Get.snackbar('Action Incomplete', response.statusCode.toString());
    }
  }

  @override
  void onClose() {
    firstNameTextEditingController.dispose();
    lastNameTextEditingController.dispose();
    emailTextEditingController.dispose();
    mobileTextEditingController.dispose();
    passwordTextEditingController.dispose();
    super.onClose();
  }
}
