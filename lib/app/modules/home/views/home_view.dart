import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/badge_chip.dart';
import '../../../data/models/tugas_model.dart';
import '../../../routes/app_pages.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            controller.tugas.update();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 20),
                _buildStatGrid(),
                const SizedBox(height: 24),
                _buildProgressCard(),
                const SizedBox(height: 24),
                _buildUpcomingSection(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Obx(() {
      final user = controller.auth.currentUser.value;
      final nama = user?.nama ?? 'Mahasiswa';
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: AppColors.brandGradient,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.35),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Halo, tetap semangat! 👋',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    nama,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    user?.prodi ?? '',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.white.withValues(alpha: 0.25),
              backgroundImage: (user?.fotoProfil != null && user!.fotoProfil!.isNotEmpty)
                  ? AssetImage(user.fotoProfil!)
                  : null,
              child: (user?.fotoProfil != null && user!.fotoProfil!.isNotEmpty)
                  ? null
                  : Text(
                      nama.isNotEmpty ? nama[0].toUpperCase() : 'M',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildStatGrid() {
    return Obx(() {
      final t = controller.tugas;
      final items = [
        {'label': 'Total Tugas', 'value': t.totalTugas, 'color': AppColors.primary, 'icon': Icons.assignment_rounded},
        {'label': 'Selesai', 'value': t.totalSelesai, 'color': AppColors.statusSelesai, 'icon': Icons.check_circle_rounded},
        {'label': 'Diproses', 'value': t.totalProses, 'color': AppColors.statusProses, 'icon': Icons.timelapse_rounded},
        {'label': 'Terlambat', 'value': t.totalTerlambat, 'color': AppColors.statusTerlambat, 'icon': Icons.warning_rounded},
      ];
      return GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.5,
        children: items.map((it) {
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: (it['color'] as Color).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(it['icon'] as IconData, color: it['color'] as Color, size: 20),
                ),
                const SizedBox(height: 6),
                Text(
                  '${it['value']}',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                Text(
                  it['label'] as String,
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
          );
        }).toList(),
      );
    });
  }

  Widget _buildProgressCard() {
    return Obx(() {
      final progress = controller.tugas.progressKeseluruhan;
      return Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Progress Keseluruhan', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                Text('${(progress * 100).toStringAsFixed(0)}%',
                    style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.primary)),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 10,
                backgroundColor: AppColors.surfaceMuted,
                valueColor: const AlwaysStoppedAnimation(AppColors.accentCyan),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildUpcomingSection(BuildContext context) {
    return Obx(() {
      final upcoming = controller.tugas.tugasMendatang.take(5).toList();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Deadline Mendatang', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              TextButton(
                onPressed: () => Get.toNamed(Routes.TUGAS_FORM),
                child: const Text('+ Tambah'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (upcoming.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [
                  Icon(Icons.celebration_rounded, size: 40, color: AppColors.accentOrange),
                  SizedBox(height: 8),
                  Text('Belum ada tugas. Yuk tambahkan!', style: TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            )
          else
            ...upcoming.map((t) => _upcomingCard(t)),
        ],
      );
    });
  }

  Widget _upcomingCard(TugasModel t) {
    final terlambat = t.isTerlambat;
    final sisaHari = t.sisaHari;
    final labelSisa = terlambat
        ? 'Terlambat ${sisaHari.abs()} hari'
        : sisaHari == 0
            ? 'Deadline hari ini'
            : '$sisaHari hari lagi';
    final warnaSisa = terlambat
        ? AppColors.statusTerlambat
        : sisaHari <= 2
            ? AppColors.statusProses
            : AppColors.statusSelesai;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 3))],
      ),
      child: InkWell(
        onTap: () => Get.toNamed(Routes.TUGAS_EDIT, arguments: t.id),
        borderRadius: BorderRadius.circular(18),
        child: Row(
          children: [
            Container(
              width: 6,
              height: 46,
              decoration: BoxDecoration(
                color: AppColors.kategoriColor(t.kategori),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.judul, style: const TextStyle(fontWeight: FontWeight.w700), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text(
                    '${t.kategori} • ${DateFormat('d MMM yyyy').format(t.deadline)}',
                    style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            BadgeChip(text: labelSisa, color: warnaSisa),
          ],
        ),
      ),
    );
  }
}
