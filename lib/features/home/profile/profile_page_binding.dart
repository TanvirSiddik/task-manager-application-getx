import 'package:get/get.dart';
import 'package:task_manager_getx/features/home/profile/profile_page_controller.dart';

class ProfilePageBinding extends Bindings {
  @override
  void dependencies() {
   Get.lazyPut(() => ProfilePageController());
  }
}