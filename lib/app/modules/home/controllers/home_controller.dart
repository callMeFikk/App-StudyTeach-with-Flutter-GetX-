import 'package:get/get.dart';

class HomeController extends GetxController {
  // Observable untuk bottom navigation
  var currentNavIndex = 0.obs;

  // Method untuk mengubah index navigation
  void changeNavIndex(int index) {
    currentNavIndex.value = index;

    // Handle navigation berdasarkan index
    switch (index) {
      case 0:
        // Home (sudah di halaman ini)
        break;
      case 1:
        // Navigate ke Courses
        // Get.toNamed('/courses');
        break;
      case 2:
        // Navigate ke Profile
        // Get.toNamed('/profile');
        break;
      case 3:
        // Navigate ke Notifications
        // Get.toNamed('/notifications');
        break;
      case 4:
        // Navigate ke Settings
        // Get.toNamed('/settings');
        break;
    }
  }
}
