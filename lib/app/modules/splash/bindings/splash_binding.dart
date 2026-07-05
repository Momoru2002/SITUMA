import 'package:get/get.dart';

import '../controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    // PENTING: pakai Get.put (bukan lazyPut) supaya SplashController
    // langsung dibuat & onReady() langsung jalan, walaupun SplashView
    // tidak pernah memanggil `controller.xxx` di UI-nya.
    Get.put<SplashController>(SplashController());
  }
}
