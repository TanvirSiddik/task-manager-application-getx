import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:task_manager_getx/features/home/profile/profile_page_controller.dart';

class ProfilePage extends GetView<ProfilePageController> {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: const Text('Edit Profile'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            spacing: 16,
            children: [
              CupertinoTextField(
                controller: controller.firstNameTextEditingController,
              ),
              CupertinoTextField(
                controller: controller.lastNameTextEditingController,
              ),
              CupertinoTextField(
                controller: controller.emailTextEditingController,
              ),
              CupertinoTextField(
                controller: controller.mobileTextEditingController,
              ),
              CupertinoTextField(
                controller: controller.passwordTextEditingController,
              ),
              const SizedBox(height: 20),
              CupertinoButton.tinted(
                onPressed: controller.updateUserModel,
                child: const Text('Update'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
