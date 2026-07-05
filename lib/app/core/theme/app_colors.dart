import 'package:flutter/material.dart';

/// Palet warna "Gen-Z" untuk SITUMA.
/// Kombinasi ungu-pink yang playful + aksen neon lime/cyan,
/// dipadukan dengan background lembut supaya tetap nyaman dibaca.
class AppColors {
  AppColors._();

  // Warna utama (brand)
  static const Color primary = Color(0xFF7C3AED); // ungu vibrant
  static const Color primaryDark = Color(0xFF5B21B6);
  static const Color secondary = Color(0xFFFF4D8D); // hot pink
  static const Color accentLime = Color(0xFFC6FF3C); // neon lime
  static const Color accentCyan = Color(0xFF22D3EE); // cyan segar
  static const Color accentOrange = Color(0xFFFFA53D); // oranye ceria

  // Background & permukaan
  static const Color bg = Color(0xFFF7F3FF); // lavender super soft
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF1EEFB);

  // Teks
  static const Color textPrimary = Color(0xFF1E1B2E);
  static const Color textSecondary = Color(0xFF6B6580);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Status tugas
  static const Color statusSelesai = Color(0xFF12B76A);
  static const Color statusProses = Color(0xFFFFB020);
  static const Color statusBelum = Color(0xFF8B87A0);
  static const Color statusTerlambat = Color(0xFFFF5A5F);

  // Gradient andalan (dipakai di header, tombol utama, splash)
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );

  static const LinearGradient limeCyanGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentCyan, accentLime],
  );

  /// Warna badge sesuai status tugas.
  static Color statusColor(String status) {
    switch (status) {
      case 'Selesai':
        return statusSelesai;
      case 'Proses':
        return statusProses;
      default:
        return statusBelum;
    }
  }

  /// Warna khas per kategori tugas, supaya tiap kategori punya "vibe" sendiri.
  static Color kategoriColor(String kategori) {
    switch (kategori) {
      case 'Tugas Harian':
        return accentCyan;
      case 'Tugas Besar':
        return accentOrange;
      case 'UTS/UAS':
        return secondary;
      case 'Skripsi/TA':
        return primary;
      default:
        return statusBelum;
    }
  }
}
