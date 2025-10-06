import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:task_manager_getx/features/home/home/home_page_controller.dart';

class HomePage extends GetView<HomePageController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: InkWell(
              onTap: controller.toProfileDetails,
              child: CircleAvatar(),
            ),
          ),
          title: const Text('Home Page'),
          actions: [
            CupertinoButton(
              onPressed: controller.logOut,
              child: Icon(Iconsax.logout_1_copy),
            ),
          ],
        ),
        body: controller
            .navigationDestinationPages[controller.selectedIndex.value],
        bottomNavigationBar: NavigationBar(
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected: controller.changePage,
          destinations: [
            NavigationDestination(
              icon: Icon(Iconsax.home_1_copy),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Iconsax.clipboard_tick_copy),
              label: 'Completed',
            ),
            NavigationDestination(
              icon: Icon(Iconsax.forbidden_2_copy),
              label: 'Canceled',
            ),
            NavigationDestination(
              icon: Icon(Iconsax.activity_copy),
              label: 'Home',
            ),
          ],
        ),
      );
    });
  }
}
