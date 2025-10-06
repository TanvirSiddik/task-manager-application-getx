import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'sign_in_controller.dart';

class SignInPage extends GetView<SignInController> {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter GetX')),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              spacing: 30,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Get Started With', style: Get.textTheme.titleLarge),
                CupertinoTextField(
                  controller: controller.emailController,
                  placeholder: 'Enter email',
                ),
                CupertinoTextField(
                  controller: controller.passwordController,
                  placeholder: 'Enter password',
                ),
                CupertinoButton.tinted(
                  minimumSize: Size(500, 10),
                  onPressed: controller.signIn,
                  child: Icon(Icons.arrow_forward_ios),
                ),
                CupertinoButton(
                  onPressed: null,
                  child: Text(
                    'forgot password?',
                    style: Get.textTheme.bodySmall,
                  ),
                ),
                RichText(
                  text: TextSpan(
                    text: 'Don\t have account? ',
                    style: const TextStyle(color: Colors.black),
                    children: [
                      TextSpan(
                        text: 'Sign Up',
                        style: const TextStyle(color: Colors.green),
                        recognizer: TapGestureRecognizer(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
