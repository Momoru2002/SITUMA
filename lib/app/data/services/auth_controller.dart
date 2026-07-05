import 'package:get/get.dart';

import '../models/user_model.dart';
import 'storage_service.dart';

/// Mengelola autentikasi sederhana (register, login, session, logout)
/// dengan penyimpanan lokal lewat GetStorage. Materi: state management,
/// autentikasi, dan local storage.
class AuthController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  final RxBool isLoggedIn = false.obs;
  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);

  @override
  void onInit() {
    super.onInit();
    _seedOrUpdateDemoAccount();
    _restoreSession();
  }

  List<UserModel> get _users => _storage
      .readUsers()
      .map((e) => UserModel.fromJson(Map<String, dynamic>.from(e as Map)))
      .toList();

  Future<void> _saveUsers(List<UserModel> users) =>
      _storage.writeUsers(users.map((u) => u.toJson()).toList());

  /// Menjamin akun demo (almas) selalu ada & datanya sinkron dengan kode,
  /// TIDAK PEDULI apakah storage sudah pernah terisi data lama sebelumnya
  /// (misalnya dari versi aplikasi sebelum akun demo diganti namanya).
  /// Ini upsert berdasarkan username, bukan sekadar cek "storage kosong".
  void _seedOrUpdateDemoAccount() {
    const demoUsername = 'almas';
    final users = _users;
    final index = users.indexWhere(
      (u) => u.username.toLowerCase() == demoUsername,
    );

    final demoUser = UserModel(
      username: demoUsername,
      password: 'almas123',
      nama: 'Muhammad Almas Albirra Hamid',
      nim: '230401193',
      prodi: 'Teknik Informatika UMRI',
      fotoProfil: 'assets/images/profile_almas.png',
    );

    if (index == -1) {
      // Belum ada -> tambahkan baru.
      users.add(demoUser);
    } else {
      // Sudah ada (mungkin dari data lama) -> sinkronkan datanya.
      users[index] = demoUser;
    }
    _saveUsers(users);
  }

  /// Helper pengganti `firstWhereOrNull` supaya tidak bergantung pada
  /// package tambahan (collection) yang belum tentu ter-resolve.
  UserModel? _findUser(List<UserModel> users, bool Function(UserModel) test) {
    for (final u in users) {
      if (test(u)) return u;
    }
    return null;
  }

  void _restoreSession() {
    final username = _storage.readSession();
    if (username != null) {
      final user = _findUser(_users, (u) => u.username == username);
      if (user != null) {
        currentUser.value = user;
        isLoggedIn.value = true;
      }
    }
  }

  /// Mengembalikan null jika sukses, atau pesan error jika gagal.
  String? login(String username, String password) {
    if (username.trim().isEmpty || password.trim().isEmpty) {
      return 'Username dan password wajib diisi';
    }
    final user = _findUser(
      _users,
      (u) => u.username.toLowerCase() == username.trim().toLowerCase(),
    );
    if (user == null) {
      return 'Akun tidak ditemukan, silakan daftar dulu';
    }
    if (user.password != password) {
      return 'Password salah, coba lagi';
    }
    currentUser.value = user;
    isLoggedIn.value = true;
    _storage.writeSession(user.username);
    return null;
  }

  /// Mengembalikan null jika sukses, atau pesan error jika gagal.
  String? register({
    required String username,
    required String password,
    required String confirmPassword,
    required String nama,
    required String nim,
    required String prodi,
  }) {
    if ([username, password, confirmPassword, nama, nim, prodi]
        .any((e) => e.trim().isEmpty)) {
      return 'Semua field wajib diisi';
    }
    if (password.length < 6) {
      return 'Password minimal 6 karakter';
    }
    if (password != confirmPassword) {
      return 'Konfirmasi password tidak sama';
    }
    final users = _users;
    final exists = users.any(
      (u) => u.username.toLowerCase() == username.trim().toLowerCase(),
    );
    if (exists) {
      return 'Username sudah dipakai, coba yang lain';
    }

    final newUser = UserModel(
      username: username.trim(),
      password: password,
      nama: nama.trim(),
      nim: nim.trim(),
      prodi: prodi.trim(),
    );
    users.add(newUser);
    _saveUsers(users);

    // Auto-login setelah daftar supaya alur lebih mulus.
    currentUser.value = newUser;
    isLoggedIn.value = true;
    _storage.writeSession(newUser.username);
    return null;
  }

  void logout() {
    _storage.clearSession();
    isLoggedIn.value = false;
    currentUser.value = null;
  }
}
