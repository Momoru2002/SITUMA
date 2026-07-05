import 'package:get/get.dart';

import '../models/tugas_model.dart';
import 'storage_service.dart';

/// Mengelola seluruh data tugas: CRUD, pencarian, filter, dan statistik
/// dashboard. Ini adalah "sumber kebenaran" data yang dipakai bersama oleh
/// Home, Kategori, dan daftar Tugas (single instance / permanent).
class TugasController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  final RxList<TugasModel> daftarTugas = <TugasModel>[].obs;

  final RxString searchQuery = ''.obs;
  final RxString filterKategori = 'Semua'.obs;
  final RxString filterStatus = 'Semua'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadFromStorage();
  }

  void _loadFromStorage() {
    final raw = _storage.readTugas();
    daftarTugas.assignAll(
      raw.map((e) => TugasModel.fromJson(Map<String, dynamic>.from(e as Map))),
    );
    _sortByDeadline();
  }

  Future<void> _persist() async {
    await _storage.writeTugas(daftarTugas.map((t) => t.toJson()).toList());
  }

  void _sortByDeadline() {
    daftarTugas.sort((a, b) => a.deadline.compareTo(b.deadline));
  }

  // ---------------- CRUD ----------------

  Future<void> tambahTugas(TugasModel tugas) async {
    daftarTugas.add(tugas);
    _sortByDeadline();
    await _persist();
  }

  Future<void> updateTugas(String id, TugasModel updated) async {
    final index = daftarTugas.indexWhere((t) => t.id == id);
    if (index != -1) {
      daftarTugas[index] = updated;
      _sortByDeadline();
      await _persist();
    }
  }

  Future<void> hapusTugas(String id) async {
    daftarTugas.removeWhere((t) => t.id == id);
    await _persist();
  }

  TugasModel? cariById(String id) {
    for (final t in daftarTugas) {
      if (t.id == id) return t;
    }
    return null;
  }

  // ---------------- Filter & pencarian ----------------

  void setSearch(String value) => searchQuery.value = value;
  void setFilterKategori(String value) => filterKategori.value = value;
  void setFilterStatus(String value) => filterStatus.value = value;

  void resetFilter() {
    filterKategori.value = 'Semua';
    filterStatus.value = 'Semua';
    searchQuery.value = '';
  }

  List<TugasModel> get hasilFilter {
    return daftarTugas.where((t) {
      final cocokKategori =
          filterKategori.value == 'Semua' || t.kategori == filterKategori.value;
      final cocokStatus =
          filterStatus.value == 'Semua' || t.status == filterStatus.value;
      final cocokSearch = searchQuery.value.trim().isEmpty ||
          t.judul.toLowerCase().contains(searchQuery.value.trim().toLowerCase());
      return cocokKategori && cocokStatus && cocokSearch;
    }).toList();
  }

  // ---------------- Statistik dashboard ----------------

  int get totalTugas => daftarTugas.length;

  int get totalSelesai => daftarTugas.where((t) => t.status == 'Selesai').length;

  int get totalProses => daftarTugas.where((t) => t.status == 'Proses').length;

  int get totalBelum => daftarTugas.where((t) => t.status == 'Belum').length;

  int get totalTerlambat => daftarTugas.where((t) => t.isTerlambat).length;

  double get progressKeseluruhan =>
      totalTugas == 0 ? 0 : totalSelesai / totalTugas;

  int jumlahPerKategori(String kategori) =>
      daftarTugas.where((t) => t.kategori == kategori).length;

  /// Tugas yang belum selesai, diurutkan dari deadline paling dekat.
  List<TugasModel> get tugasMendatang {
    final list = daftarTugas.where((t) => !t.isSelesai).toList();
    list.sort((a, b) => a.deadline.compareTo(b.deadline));
    return list;
  }
}
