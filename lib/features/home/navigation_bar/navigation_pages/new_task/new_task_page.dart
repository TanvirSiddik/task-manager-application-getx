import 'package:flutter/material.dart';
import 'package:task_manager_getx/data/services/auth_controller.dart';

class NewTaskPage extends StatelessWidget {
  const NewTaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text(AuthController.accessToken.toString())),
    );
  }
}
