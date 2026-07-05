import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../data/models/tugas_model.dart';
import '../controllers/tugas_edit_controller.dart';

class TugasEditView extends GetView<TugasEditController> {
  const TugasEditView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        title: const Text('Edit Tugas', style: TextStyle(color: AppColors.textPrimary)),
        actions: [
          IconButton(
            onPressed: controller.konfirmasiHapus,
            icon: const Icon(Icons.delete_outline_rounded, color: AppColors.statusTerlambat),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: controller.txtJudul,
                decoration: const InputDecoration(labelText: 'Judul Tugas', prefixIcon: Icon(Icons.title_rounded)),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: controller.txtDeskripsi,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Deskripsi (opsional)', prefixIcon: Icon(Icons.notes_rounded)),
              ),
              const SizedBox(height: 14),
              const Text('Kategori', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
              const SizedBox(height: 8),
              Obx(() => Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: kDaftarKategori.map((k) => _pill(
                          label: k,
                          selected: controller.kategori.value == k,
                          color: AppColors.kategoriColor(k),
                          onTap: () => controller.setKategori(k),
                        )).toList(),
                  )),
              const SizedBox(height: 18),
              const Text('Status', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
              const SizedBox(height: 8),
              Obx(() => Wrap(
                    spacing: 8,
                    children: kDaftarStatus.map((s) => _pill(
                          label: s,
                          selected: controller.status.value == s,
                          color: AppColors.statusColor(s),
                          onTap: () => controller.setStatus(s),
                        )).toList(),
                  )),
              const SizedBox(height: 18),
              const Text('Prioritas', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
              const SizedBox(height: 8),
              Obx(() => Wrap(
                    spacing: 8,
                    children: kDaftarPrioritas.map((p) => _pill(
                          label: p,
                          selected: controller.prioritas.value == p,
                          color: AppColors.primary,
                          onTap: () => controller.setPrioritas(p),
                        )).toList(),
                  )),
              const SizedBox(height: 18),
              const Text('Deadline', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
              const SizedBox(height: 8),
              Obx(() => InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => controller.pilihTanggal(context),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceMuted,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_month_rounded, color: AppColors.primary),
                          const SizedBox(width: 10),
                          Text(
                            DateFormat('EEEE, d MMMM yyyy').format(controller.deadline.value),
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  )),
              const SizedBox(height: 28),
              GradientButton(
                label: 'Simpan Perubahan',
                icon: Icons.check_circle_outline_rounded,
                onPressed: controller.simpanPerubahan,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pill({required String label, required bool selected, required Color color, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? color : color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : color,
            fontWeight: FontWeight.w700,
            fontSize: 12.5,
          ),
        ),
      ),
    );
  }
}
