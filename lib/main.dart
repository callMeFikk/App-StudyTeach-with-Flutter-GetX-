import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  final box = GetStorage();
  final bool isLoggedIn = box.read('isLoggedIn') == true;
  final bool isRegistered = box.read('isRegistered') == true;

  // Tentukan initial route
  String initialRoute;

  if (isLoggedIn) {
    initialRoute = Routes.HOME;
  } else if (isRegistered) {
    initialRoute = Routes.LOGIN;
  } else {
    initialRoute = Routes.PAGE;
  }

  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "StudyTeach App",
      initialRoute: initialRoute,
      getPages: AppPages.routes,
    ),
  );
}
