import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/tugas_model.dart';
import '../../../data/services/tugas_controller.dart';

/// Form edit tugas. Menerima id tugas lewat Get.arguments, lalu memuat
/// data aslinya dari TugasController pada onReady (sama seperti pola
/// pada materi "Edit Progress" di referensi login GetX).
class TugasEditController extends GetxController {
  final TugasController _tugasController = Get.find<TugasController>();

  late TugasModel _original;

  final txtJudul = TextEditingController();
  final txtDeskripsi = TextEditingController();

  final Rx<String> kategori = kDaftarKategori.first.obs;
  final Rx<String> prioritas = 'Sedang'.obs;
  final Rx<String> status = 'Belum'.obs;
  final Rx<DateTime> deadline = Rx<DateTime>(DateTime.now());

  @override
  void onReady() {
    super.onReady();
    final id = Get.arguments as String;
    final data = _tugasController.cariById(id);

    if (data == null) {
      Get.back();
      Get.snackbar('Error', 'Data tugas tidak ditemukan', snackPosition: SnackPosition.BOTTOM);
      return;
    }

    _original = data;
    txtJudul.text = data.judul;
    txtDeskripsi.text = data.deskripsi;
    kategori.value = data.kategori;
    prioritas.value = data.prioritas;
    status.value = data.status;
    deadline.value = data.deadline;
  }

  void setKategori(String v) => kategori.value = v;
  void setPrioritas(String v) => prioritas.value = v;
  void setStatus(String v) => status.value = v;

  Future<void> pilihTanggal(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: deadline.value,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 3)),
    );
    if (picked != null) {
      deadline.value = picked;
    }
  }

  Future<void> simpanPerubahan() async {
    final judul = txtJudul.text.trim();
    if (judul.isEmpty) {
      Get.snackbar('Peringatan', 'Judul tugas tidak boleh kosong', snackPosition: SnackPosition.BOTTOM);
      return;
    }

    final updated = _original.copyWith(
      judul: judul,
      deskripsi: txtDeskripsi.text.trim(),
      kategori: kategori.value,
      prioritas: prioritas.value,
      status: status.value,
      deadline: deadline.value,
    );

    await _tugasController.updateTugas(_original.id, updated);

    Get.back();
    Get.snackbar('Berhasil', 'Perubahan tugas disimpan', snackPosition: SnackPosition.BOTTOM);
  }

  void konfirmasiHapus() {
    Get.defaultDialog(
      title: 'Hapus Tugas?',
      middleText: 'Tindakan ini tidak bisa dibatalkan.',
      textConfirm: 'Hapus',
      textCancel: 'Batal',
      confirmTextColor: Get.theme.colorScheme.onPrimary,
      buttonColor: Get.theme.colorScheme.error,
      onConfirm: () async {
        await _tugasController.hapusTugas(_original.id);
        Get.back(); // tutup dialog
        Get.back(); // tutup halaman edit
        Get.snackbar('Berhasil', 'Tugas berhasil dihapus', snackPosition: SnackPosition.BOTTOM);
      },
    );
  }

  @override
  void onClose() {
    txtJudul.dispose();
    txtDeskripsi.dispose();
    super.onClose();
  }
}
