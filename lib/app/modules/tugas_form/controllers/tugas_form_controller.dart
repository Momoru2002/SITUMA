import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/tugas_model.dart';
import '../../../data/services/tugas_controller.dart';

/// Form untuk menambah tugas baru. Terpisah dari TugasController (yang
/// menyimpan daftar) supaya state form (text controller, dropdown) tidak
/// bercampur dengan state daftar tugas.
class TugasFormController extends GetxController {
  final TugasController _tugasController = Get.find<TugasController>();

  final txtJudul = TextEditingController();
  final txtDeskripsi = TextEditingController();

  final Rx<String> kategori = kDaftarKategori.first.obs;
  final Rx<String> prioritas = 'Sedang'.obs;
  final Rx<DateTime> deadline = Rx<DateTime>(DateTime.now().add(const Duration(days: 3)));

  void setKategori(String v) => kategori.value = v;
  void setPrioritas(String v) => prioritas.value = v;

  Future<void> pilihTanggal(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: deadline.value,
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 3)),
    );
    if (picked != null) {
      deadline.value = picked;
    }
  }

  Future<void> simpan() async {
    final judul = txtJudul.text.trim();
    if (judul.isEmpty) {
      Get.snackbar(
        'Peringatan',
        'Judul tugas tidak boleh kosong',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final baru = TugasModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      judul: judul,
      deskripsi: txtDeskripsi.text.trim(),
      kategori: kategori.value,
      prioritas: prioritas.value,
      status: 'Belum',
      deadline: deadline.value,
      createdAt: DateTime.now(),
    );

    await _tugasController.tambahTugas(baru);

    Get.back();
    Get.snackbar(
      'Berhasil',
      'Tugas "$judul" berhasil ditambahkan',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  void onClose() {
    txtJudul.dispose();
    txtDeskripsi.dispose();
    super.onClose();
  }
}
