import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../data/models/user_model.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Obx(() {
          final user = controller.auth.currentUser.value;
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
            child: Column(
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    gradient: AppColors.brandGradient,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 8)),
                    ],
                  ),
                  child: ClipOval(
                    child: (user?.fotoProfil != null && user!.fotoProfil!.isNotEmpty)
                        ? Image.asset(
                            user.fotoProfil!,
                            width: 96,
                            height: 96,
                            fit: BoxFit.cover,
                          )
                        : Center(
                            child: Text(
                              (user?.nama.isNotEmpty ?? false) ? user!.nama[0].toUpperCase() : 'M',
                              style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w800),
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(user?.nama ?? '-', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                Text('@${user?.username ?? '-'}', style: const TextStyle(color: AppColors.textSecondary)),
                const SizedBox(height: 24),
                _infoCard(user),
                const SizedBox(height: 16),
                _statCard(),
                const SizedBox(height: 24),
                GradientButton(
                  label: 'Logout',
                  icon: Icons.logout_rounded,
                  gradient: LinearGradient(colors: [AppColors.statusTerlambat, AppColors.secondary]),
                  onPressed: controller.konfirmasiLogout,
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _infoCard(UserModel? user) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Biodata Mahasiswa', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
          const SizedBox(height: 12),
          _infoRow(Icons.badge_rounded, 'NIM', user?.nim ?? '-'),
          _infoRow(Icons.school_rounded, 'Program Studi', user?.prodi ?? '-'),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.primary),
          const SizedBox(width: 10),
          Text('$label  ', style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
          Expanded(child: Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13))),
        ],
      ),
    );
  }

  Widget _statCard() {
    return Obx(() {
      final t = controller.tugas;
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: AppColors.limeCyanGradient,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _miniStat('${t.totalTugas}', 'Total'),
            _miniStat('${t.totalSelesai}', 'Selesai'),
            _miniStat('${t.totalTerlambat}', 'Terlambat'),
          ],
        ),
      );
    });
  }

  Widget _miniStat(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textPrimary)),
      ],
    );
  }
}
