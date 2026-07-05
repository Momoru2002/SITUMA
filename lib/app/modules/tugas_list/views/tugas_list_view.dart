import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/badge_chip.dart';
import '../../../data/models/tugas_model.dart';
import '../../../routes/app_pages.dart';
import '../controllers/tugas_list_controller.dart';

class TugasListView extends GetView<TugasListController> {
  const TugasListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () => Get.toNamed(Routes.TUGAS_FORM),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Daftar Tugas', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 14),
              _buildSearchBar(),
              const SizedBox(height: 12),
              _buildFilterChips(),
              const SizedBox(height: 12),
              Expanded(child: _buildList()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      onChanged: controller.tugas.setSearch,
      decoration: InputDecoration(
        hintText: 'Cari judul tugas...',
        prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textSecondary),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
      ),
    );
  }

  Widget _buildFilterChips() {
    return Obx(() {
      return SizedBox(
        height: 36,
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: [
            ...controller.opsiKategori.map((k) => _chip(
                  label: k,
                  selected: controller.tugas.filterKategori.value == k,
                  onTap: () => controller.tugas.setFilterKategori(k),
                )),
            const SizedBox(width: 6),
            Container(width: 1, height: 20, color: AppColors.surfaceMuted, margin: const EdgeInsets.symmetric(horizontal: 4)),
            ...controller.opsiStatus.map((s) => _chip(
                  label: s,
                  selected: controller.tugas.filterStatus.value == s,
                  onTap: () => controller.tugas.setFilterStatus(s),
                )),
          ],
        ),
      );
    });
  }

  Widget _chip({required String label, required bool selected, required VoidCallback onTap}) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? Colors.white : AppColors.textSecondary,
              fontWeight: FontWeight.w600,
              fontSize: 12.5,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildList() {
    return Obx(() {
      // ignore: unused_local_variable
      final _ = [controller.tugas.searchQuery.value, controller.tugas.filterKategori.value, controller.tugas.filterStatus.value, controller.tugas.daftarTugas.length];
      final list = controller.tugas.hasilFilter;

      if (list.isEmpty) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.inbox_rounded, size: 48, color: AppColors.statusBelum),
              SizedBox(height: 8),
              Text('Tidak ada tugas ditemukan', style: TextStyle(color: AppColors.textSecondary)),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.only(bottom: 100, top: 4),
        itemCount: list.length,
        itemBuilder: (context, index) => _tugasCard(list[index]),
      );
    });
  }

  Widget _tugasCard(TugasModel t) {
    final terlambat = t.isTerlambat;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 3))],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => Get.toNamed(Routes.TUGAS_EDIT, arguments: t.id),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(t.judul, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                  ),
                  IconButton(
                    onPressed: () => controller.konfirmasiHapus(t.id, t.judul),
                    icon: const Icon(Icons.delete_outline_rounded, color: AppColors.statusTerlambat, size: 20),
                    constraints: const BoxConstraints(),
                    padding: EdgeInsets.zero,
                  ),
                ],
              ),
              if (t.deskripsi.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(t.deskripsi, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5)),
              ],
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  BadgeChip(text: t.kategori, color: AppColors.kategoriColor(t.kategori)),
                  BadgeChip(text: t.status, color: AppColors.statusColor(t.status)),
                  BadgeChip(
                    text: terlambat ? 'Terlambat' : DateFormat('d MMM yyyy').format(t.deadline),
                    color: terlambat ? AppColors.statusTerlambat : AppColors.textSecondary,
                    icon: Icons.calendar_today_rounded,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
