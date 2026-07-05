import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../../home/views/home_view.dart';
import '../../kategori/views/kategori_view.dart';
import '../../profile/views/profile_view.dart';
import '../../tugas_list/views/tugas_list_view.dart';
import '../controllers/main_nav_controller.dart';

/// Wrapper utama setelah login: 4 tab (Home, Tugas, Kategori, Profil)
/// dikelola dengan IndexedStack supaya state tiap tab tidak reset saat
/// pindah tab. Materi: navigation & state management.
class MainNavView extends GetView<MainNavController> {
  const MainNavView({super.key});

  static const _titles = ['SITUMA', 'Daftar Tugas', 'Kategori', 'Profil'];

  static const _pages = [
    HomeView(),
    TugasListView(),
    KategoriView(),
    ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final index = controller.tabIndex.value;
      return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          flexibleSpace: Container(
            decoration: const BoxDecoration(gradient: AppColors.brandGradient),
          ),
          title: Text(_titles[index]),
        ),
        body: IndexedStack(index: index, children: _pages),
        bottomNavigationBar: _buildBottomNav(index),
      );
    });
  }

  Widget _buildBottomNav(int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 16, offset: const Offset(0, -4))],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(0, index, Icons.home_rounded, 'Home'),
              _navItem(1, index, Icons.assignment_rounded, 'Tugas'),
              _navItem(2, index, Icons.category_rounded, 'Kategori'),
              _navItem(3, index, Icons.person_rounded, 'Profil'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(int itemIndex, int activeIndex, IconData icon, String label) {
    final selected = itemIndex == activeIndex;
    return GestureDetector(
      onTap: () => controller.changeTab(itemIndex),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary.withValues(alpha: 0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: selected ? AppColors.primary : AppColors.textSecondary, size: 22),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: selected ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
