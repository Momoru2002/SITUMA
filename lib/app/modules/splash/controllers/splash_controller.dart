import 'package:get/get.dart';

import '../../../data/services/auth_controller.dart';
import '../../../routes/app_pages.dart';

/// Mengecek apakah ada sesi login tersimpan (GetStorage), lalu arahkan
/// ke Home (MAIN) atau ke halaman Login.
class SplashController extends GetxController {
  final AuthController auth = Get.find<AuthController>();

  @override
  void onReady() {
    super.onReady();
    _checkSession();
  }

  Future<void> _checkSession() async {
    await Future.delayed(const Duration(milliseconds: 1100));
    if (auth.isLoggedIn.value) {
      Get.offAllNamed(Routes.MAIN);
    } else {
      Get.offAllNamed(Routes.LOGIN);
    }
  }
}
