<h1 align="center">🎓 SITUMA</h1>
<h3 align="center">Sistem Tugas Mahasiswa</h3>

<p align="center">
  <b>Kelola tugas kuliah, UTS/UAS, dan progress skripsi/TA — dalam satu aplikasi.</b>
</p>

<p align="center">
  <img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=18&duration=3000&pause=900&color=7C3AED&center=true&vCenter=true&width=700&lines=Nggak+perlu+lagi+lupa+deadline+tugas.;Tugas+Harian+%2B+Tugas+Besar+%2B+Skripsi%2FTA.;Dibangun+dengan+Flutter+%2B+GetX.;Data+tersimpan+aman+langsung+di+perangkat."/>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white">
  <img src="https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white">
  <img src="https://img.shields.io/badge/State%20Management-GetX-7C3AED?style=flat-square">
  <img src="https://img.shields.io/badge/Storage-GetStorage-FF4D8D?style=flat-square">
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-22D3EE?style=flat-square">
  <img src="https://img.shields.io/badge/Status-Academic%20Project-C6FF3C?style=flat-square">
</p>

<br>

## 📌 Latar Belakang & Urgensi

Banyak mahasiswa lupa deadline tugas, lupa progress pengerjaan, dan akhirnya
berulang kali bertanya ke teman/dosen — *"kapan deadline-nya?"*, *"tugas ini
udah dikerjakan belum ya?"*. Masalah ini muncul karena:

- 📚 Tugas datang dari banyak mata kuliah sekaligus, tersebar di WhatsApp, kertas, atau memori masing-masing.
- 📝 Progress skripsi/TA (proposal → BAB 1–3 → seminar → sidang) perlu dipantau dalam jangka panjang, mudah lupa sudah sampai tahap mana.
- 📱 Belum ada satu aplikasi sederhana yang menyatukan **catatan tugas + pengingat deadline + status pengerjaan** khusus untuk mahasiswa.

**SITUMA** hadir sebagai jawaban — dashboard tunggal untuk semua tugas & skripsi, dengan status yang jelas dan deadline yang tidak akan terlewat lagi.

<br>

## ✨ Fitur Utama

| Fitur | Deskripsi |
|---|---|
| 🔐 **Login & Register** | Autentikasi lokal dengan sesi tersimpan (tidak perlu login ulang) |
| 🏠 **Dashboard Real-time** | Statistik total, selesai, proses, & terlambat — update otomatis |
| ✅ **CRUD Tugas** | Tambah, lihat, edit, hapus tugas dengan validasi input |
| 🔍 **Search & Filter** | Cari judul tugas, filter by kategori & status |
| 🗂️ **Kategori** | Tugas Harian, Tugas Besar, UTS/UAS, Skripsi/TA |
| ⏰ **Badge Deadline** | Merah (terlambat), Oranye (mendekat), Hijau (aman) |
| 📊 **Progress Bar** | Persentase penyelesaian tugas keseluruhan |
| 🙋 **Profil & Foto** | Biodata mahasiswa (NIM, prodi) + foto profil |
| 🎨 **UI Gen-Z** | Gradient ungu-pink, aksen neon lime & cyan, card rounded |

<br>

## 🛠️ Tech Stack

<p align="left">
  <img src="https://skillicons.dev/icons?i=flutter,dart"/>
</p>

| Layer | Package/Tool |
|---|---|
| Framework | Flutter |
| State Management | GetX (`get`) |
| Local Storage | GetStorage |
| Date Formatting | intl |
| Arsitektur | GetX Pattern (MVC-ish: Controller · View · Binding) |

<br>

## 📖 Materi Perkuliahan yang Diimplementasikan

Lebih dari 6 materi diimplementasikan dalam aplikasi ini:

| No | Materi | Implementasi di Kode |
|----|--------|------------------------|
| 1 | **State Management (GetX)** | `TugasController`, `AuthController` — `RxList`, `RxBool`, `Rx<T>`, `Obx()` |
| 2 | **Routing & Navigation (GetX)** | `app_pages.dart`, `Get.toNamed`, `Get.offAllNamed`, `Get.arguments` |
| 3 | **Local Storage / Database Lokal** | `GetStorage` via `StorageService` — data tersimpan permanen di perangkat |
| 4 | **Autentikasi (Login & Register)** | `modules/auth/login`, `modules/auth/register` dengan validasi & sesi |
| 5 | **CRUD (Create, Read, Update, Delete)** | `TugasFormView`, `TugasListView`, `TugasEditView` |
| 6 | **Search & Filter Data** | Search bar + filter kategori/status di `TugasListView` |
| 7 | **Navigasi Tab** | `MainNavView` dengan `IndexedStack` (Home, Tugas, Kategori, Profil) |
| 8 | **Form & Validasi Input** | Validasi judul kosong, password minimal 6 karakter, konfirmasi password |
| 9 | **Dialog & Notifikasi UI** | `Get.defaultDialog`, `Get.snackbar` |
| 10 | **Custom UI/Tema** | `AppColors`, `AppTheme`, gradient, custom widget |

<br>

## 📂 Struktur Folder

```
lib/
├── main.dart
└── app/
    ├── core/
    │   ├── theme/          # AppColors & AppTheme (palet Gen-Z)
    │   ├── widgets/        # GradientButton, BadgeChip
    │   └── bindings/       # InitialBinding (global controllers)
    ├── data/
    │   ├── models/         # TugasModel, UserModel
    │   └── services/       # StorageService, AuthController, TugasController
    ├── modules/
    │   ├── splash/
    │   ├── auth/login/
    │   ├── auth/register/
    │   ├── main_nav/       # Bottom navigation wrapper
    │   ├── home/
    │   ├── kategori/
    │   ├── tugas_list/
    │   ├── tugas_form/     # Tambah tugas
    │   ├── tugas_edit/     # Edit / hapus tugas
    │   └── profile/
    └── routes/
```

<br>

## 🚀 Cara Menjalankan

```bash
flutter pub get
flutter run
```

### Akun Demo

```
Username : almas
Password : almas123
```

<br>

## 🎨 Desain UI — Palet "Gen-Z"

<p align="left">
  <img src="https://img.shields.io/badge/Primary-7C3AED?style=flat-square&color=7C3AED">
  <img src="https://img.shields.io/badge/Secondary-FF4D8D?style=flat-square&color=FF4D8D">
  <img src="https://img.shields.io/badge/Accent%20Lime-C6FF3C?style=flat-square&color=C6FF3C">
  <img src="https://img.shields.io/badge/Accent%20Cyan-22D3EE?style=flat-square&color=22D3EE">
</p>

Gradient ungu-pink (`#7C3AED` → `#FF4D8D`) sebagai warna utama, dipadukan aksen
neon lime & cyan. Kartu serba rounded (radius 16–24) dengan shadow lembut —
lihat `lib/app/core/theme/app_colors.dart`.

<br>

## 🗺️ Roadmap

- [ ] Notifikasi lokal (push reminder) H-1 sebelum deadline
- [ ] Multi-akun dengan data terpisah per pengguna
- [ ] Sinkronisasi cloud (Firebase)
- [ ] Kalender bulanan untuk melihat semua deadline

<br>

---

<p align="center">
  <b>Muhammad Almas Albirra Hamid</b><br/>
  <sub>NIM 230401193 · Teknik Informatika · Universitas Muhammadiyah Riau</sub>
</p>

<p align="center">
  <a href="mailto:seriesmomoru@gmail.com"><img src="https://img.shields.io/badge/Email-EA4335?style=flat-square&logo=gmail&logoColor=white"></a>
  <a href="https://www.linkedin.com/in/muhammad-almas-albirra-hamid-3812202b8"><img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white"></a>
  <a href="https://x.com/Mr_Momoru"><img src="https://img.shields.io/badge/X-000000?style=flat-square&logo=x&logoColor=white"></a>
</p>

<p align="center">
  <i>"Good apps don't just track tasks — they take the worry off your plate."</i>
</p>