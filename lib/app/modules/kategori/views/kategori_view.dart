import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../controllers/kategori_controller.dart';

class KategoriView extends GetView<KategoriController> {
  const KategoriView({super.key});

  IconData _iconFor(String kategori) {
    switch (kategori) {
      case 'Tugas Harian':
        return Icons.today_rounded;
      case 'Tugas Besar':
        return Icons.book_rounded;
      case 'UTS/UAS':
        return Icons.edit_note_rounded;
      case 'Skripsi/TA':
        return Icons.school_rounded;
      default:
        return Icons.folder_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Kategori Tugas', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              const Text(
                'Pilih kategori untuk melihat & mengelola tugas terkait',
                style: TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: GridView.builder(
                  itemCount: controller.daftarKategori.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 1.1,
                  ),
                  itemBuilder: (context, index) {
                    final kategori = controller.daftarKategori[index];
                    final warna = AppColors.kategoriColor(kategori);
                    return InkWell(
                      borderRadius: BorderRadius.circular(22),
                      onTap: () => controller.bukaKategori(kategori),
                      child: Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: warna.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: warna.withValues(alpha: 0.25)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: warna,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(_iconFor(kategori), color: Colors.white, size: 22),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              kategori,
                              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                            ),
                            const SizedBox(height: 4),
                            // Hanya bagian jumlah ini yang perlu reactive,
                            // jadi Obx dipasang di sini saja (membaca RxList
                            // daftarTugas lewat jumlahPerKategori).
                            Obx(() {
                              final jumlah = controller.tugas.jumlahPerKategori(kategori);
                              return Text(
                                '$jumlah tugas',
                                style: TextStyle(color: warna, fontWeight: FontWeight.w700, fontSize: 12),
                              );
                            }),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
