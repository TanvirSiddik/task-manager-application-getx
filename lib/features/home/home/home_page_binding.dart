import 'package:get/get.dart';

import 'package:task_manager_getx/features/home/home/home_page_controller.dart';

class HomePageBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(HomePageController());
  }
}
