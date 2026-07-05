import 'package:get/get.dart';

import '../../../data/services/tugas_controller.dart';

/// Mengatur tab aktif pada BottomNavigationBar (Home, Tugas, Kategori, Profil).
class MainNavController extends GetxController {
  final RxInt tabIndex = 0.obs;

  void changeTab(int index) => tabIndex.value = index;

  /// Dipanggil dari halaman Kategori: pindah ke tab Tugas dan
  /// otomatis menyaring berdasarkan kategori yang dipilih.
  void bukaTugasByKategori(String kategori) {
    final tugasController = Get.find<TugasController>();
    tugasController.resetFilter();
    tugasController.setFilterKategori(kategori);
    tabIndex.value = 1;
  }
}
