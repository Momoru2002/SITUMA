import 'package:get/get.dart';

import '../../data/services/auth_controller.dart';
import '../../data/services/storage_service.dart';
import '../../data/services/tugas_controller.dart';
import '../../modules/main_nav/controllers/main_nav_controller.dart';
import '../../modules/home/controllers/home_controller.dart';
import '../../modules/kategori/controllers/kategori_controller.dart';
import '../../modules/tugas_list/controllers/tugas_list_controller.dart';
import '../../modules/profile/controllers/profile_controller.dart';

/// Didaftarkan sekali di GetMaterialApp(initialBinding: ...) supaya
/// service & controller inti tersedia secara global di seluruh aplikasi
/// tanpa perlu binding berulang di setiap halaman.
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Service & data inti
    Get.put(StorageService(), permanent: true);
    Get.put(AuthController(), permanent: true);
    Get.put(TugasController(), permanent: true);

    // Controller untuk 4 tab bottom navigation
    Get.put(MainNavController(), permanent: true);
    Get.put(HomeController(), permanent: true);
    Get.put(KategoriController(), permanent: true);
    Get.put(TugasListController(), permanent: true);
    Get.put(ProfileController(), permanent: true);
  }
}
