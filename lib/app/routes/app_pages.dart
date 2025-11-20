import 'package:app_study_schedule/app/modules/home/bindings/home_binding.dart';
import 'package:app_study_schedule/app/modules/home/preview/home_page.dart';
import 'package:app_study_schedule/app/modules/home/preview/welcome_v1.dart';
import 'package:app_study_schedule/app/modules/home/preview/welcome_v2.dart';
import 'package:app_study_schedule/app/modules/home/preview/welcome_v3.dart';
import 'package:app_study_schedule/app/modules/home/services/login.dart';
import 'package:app_study_schedule/app/modules/home/services/login_or_regis.dart';
import 'package:app_study_schedule/app/modules/home/services/regis.dart';

import 'package:get/get.dart';

import '../modules/home/views/home_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(name: _Paths.PAGE, page: () => const HomePage()),
    GetPage(name: _Paths.WELCOME_V1, page: () => const WelcomeV1()),
    GetPage(name: _Paths.WELCOME_V2, page: () => const WelcomeV2()),
    GetPage(name: _Paths.WELCOME_V3, page: () => const WelcomeV3()),
    GetPage(name: _Paths.LOGINORREGIS, page: () => const LoginOrRegis()),
    GetPage(name: _Paths.LOGIN, page: () => const Login()),
    GetPage(name: _Paths.REGISTER, page: () => const Regis()),
  ];
}
