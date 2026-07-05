import 'package:get/get.dart';

import '../../../data/services/auth_controller.dart';
import '../../../data/services/tugas_controller.dart';

/// Home tidak menyimpan state sendiri - cukup membaca data dari
/// AuthController (profil) dan TugasController (statistik & daftar tugas)
/// yang sudah didaftarkan sebagai singleton lewat InitialBinding.
class HomeController extends GetxController {
  final AuthController auth = Get.find<AuthController>();
  final TugasController tugas = Get.find<TugasController>();
}
