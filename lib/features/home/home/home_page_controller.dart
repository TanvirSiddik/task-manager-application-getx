import 'package:get/get.dart';
import 'package:task_manager_getx/data/services/auth_controller.dart';
import 'package:task_manager_getx/routes/app_routes.dart';

import '../navigation_bar/navigation_pages/canceled_task/canceled_task_page.dart';
import '../navigation_bar/navigation_pages/completed_task/completed_task_page.dart';
import '../navigation_bar/navigation_pages/new_task/new_task_page.dart';
import '../navigation_bar/navigation_pages/progress_task/progress_task_page.dart';

class HomePageController extends GetxController {
  RxInt selectedIndex = 0.obs;
  final navigationDestinationPages = [
    NewTaskPage(),
    CompletedTaskPage(),
    CanceledTaskPage(),
    ProgressTaskPage(),
  ];
  void changePage(int value) {
    selectedIndex.value = value;
  }

  void toProfileDetails() {
    Get.toNamed(AppRoutes.profileDetailPage);
  }

  void logOut() async {
    AuthController.accessToken = null;
    AuthController.userModel = null;
    print('before\n');
    print(AuthController.userModel);
    print('after\n');
    print(AuthController.userModel);
    await AuthController.clearUserData();
    Get.offAllNamed(AppRoutes.signIn);
  }
}
