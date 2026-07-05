import 'package:get/get.dart';

import '../../../data/services/auth_controller.dart';
import '../../../data/services/tugas_controller.dart';
import '../../../routes/app_pages.dart';

/// Menyediakan data profil mahasiswa & aksi logout dengan dialog konfirmasi
/// (pola yang sama seperti materi login GetX: Get.defaultDialog).
class ProfileController extends GetxController {
  final AuthController auth = Get.find<AuthController>();
  final TugasController tugas = Get.find<TugasController>();

  void konfirmasiLogout() {
    Get.defaultDialog(
      title: 'Konfirmasi Logout',
      middleText: 'Apakah kamu yakin ingin keluar dari SITUMA?',
      textConfirm: 'Ya, Keluar',
      textCancel: 'Batal',
      confirmTextColor: Get.theme.colorScheme.onPrimary,
      buttonColor: Get.theme.colorScheme.primary,
      onConfirm: () {
        auth.logout();
        Get.offAllNamed(Routes.LOGIN);
      },
    );
  }
}
