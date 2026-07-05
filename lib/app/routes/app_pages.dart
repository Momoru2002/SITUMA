// ignore_for_file: constant_identifier_names
import 'package:get/get.dart';

import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';

import '../modules/auth/login/bindings/login_binding.dart';
import '../modules/auth/login/views/login_view.dart';

import '../modules/auth/register/bindings/register_binding.dart';
import '../modules/auth/register/views/register_view.dart';

import '../modules/main_nav/views/main_nav_view.dart';

import '../modules/tugas_form/bindings/tugas_form_binding.dart';
import '../modules/tugas_form/views/tugas_form_view.dart';

import '../modules/tugas_edit/bindings/tugas_edit_binding.dart';
import '../modules/tugas_edit/views/tugas_edit_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: Routes.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.REGISTER,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: Routes.MAIN,
      page: () => const MainNavView(),
    ),
    GetPage(
      name: Routes.TUGAS_FORM,
      page: () => const TugasFormView(),
      binding: TugasFormBinding(),
    ),
    GetPage(
      name: Routes.TUGAS_EDIT,
      page: () => const TugasEditView(),
      binding: TugasEditBinding(),
    ),
  ];
}
