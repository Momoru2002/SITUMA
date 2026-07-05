import 'package:get/get.dart';

import '../../../data/services/tugas_controller.dart';
import '../../../data/models/tugas_model.dart';
import '../../main_nav/controllers/main_nav_controller.dart';

/// Menampilkan ringkasan jumlah tugas per kategori (Tugas Harian, Tugas
/// Besar, UTS/UAS, Skripsi/TA) dan menghubungkan tap kategori ke tab Tugas.
class KategoriController extends GetxController {
  final TugasController tugas = Get.find<TugasController>();
  final MainNavController mainNav = Get.find<MainNavController>();

  List<String> get daftarKategori => kDaftarKategori;

  void bukaKategori(String kategori) {
    mainNav.bukaTugasByKategori(kategori);
  }
}
