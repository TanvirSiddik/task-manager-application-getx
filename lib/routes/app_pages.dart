import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:task_manager_getx/features/auth/sign_in/sign_in_binding.dart';
import 'package:task_manager_getx/features/auth/sign_in/sign_in_page.dart';
import 'package:task_manager_getx/features/home/home/home_page.dart';
import 'package:task_manager_getx/features/home/home/home_page_binding.dart';
import 'package:task_manager_getx/features/home/profile/profile_page.dart';
import 'package:task_manager_getx/features/home/profile/profile_page_binding.dart';
import 'package:task_manager_getx/routes/app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.signIn,
      page: () => SignInPage(),
      binding: SignInBinding(),
    ),
    GetPage(
      name: AppRoutes.homePage,
      page: () => HomePage(),
      binding: HomePageBinding(),
    ),
    GetPage(
      name: AppRoutes.profileDetailPage,
      page: () => ProfilePage(),
      binding: ProfilePageBinding(),
    ),
  ];
}
