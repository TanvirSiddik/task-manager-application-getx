import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager_getx/routes/app_pages.dart';


class MyApp extends StatelessWidget {
 final  String? initialRoute;
  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context)  {
    return GetMaterialApp(
      initialRoute:  initialRoute,
      getPages: AppPages.pages,

      theme: ThemeData(
        textTheme: TextTheme(
          bodyLarge: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class GolobalBinding extends Bindings {
  @override
  void dependencies() {}
}
