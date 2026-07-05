import 'package:get/get.dart';

import '../../../data/models/tugas_model.dart';
import '../../../data/services/tugas_controller.dart';

/// Controller tipis untuk tab "Tugas": semua state pencarian & filter
/// sebenarnya disimpan di TugasController (single source of truth) agar
/// tetap sinkron dengan Home & Kategori.
class TugasListController extends GetxController {
  final TugasController tugas = Get.find<TugasController>();

  List<String> get opsiKategori => ['Semua', ...kDaftarKategori];
  List<String> get opsiStatus => ['Semua', ...kDaftarStatus];

  Future<void> hapus(String id) async {
    await tugas.hapusTugas(id);
  }

  void konfirmasiHapus(String id, String judul) {
    Get.defaultDialog(
      title: 'Hapus Tugas?',
      middleText: 'Tugas "$judul" akan dihapus permanen.',
      textConfirm: 'Hapus',
      textCancel: 'Batal',
      confirmTextColor: Get.theme.colorScheme.onPrimary,
      buttonColor: Get.theme.colorScheme.error,
      onConfirm: () async {
        await hapus(id);
        Get.back();
        Get.snackbar(
          'Berhasil',
          'Tugas berhasil dihapus',
          snackPosition: SnackPosition.BOTTOM,
        );
      },
    );
  }
}
