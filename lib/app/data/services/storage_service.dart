import 'package:get_storage/get_storage.dart';

/// Pusat akses penyimpanan lokal (GetStorage) untuk seluruh aplikasi.
/// Dipanggil sekali di main.dart lalu di-inject sebagai singleton lewat GetX.
class StorageService {
  final _box = GetStorage();

  static const String keyUsers = 'situma_users';
  static const String keySession = 'situma_session';
  static const String keyTugas = 'situma_tugas';

  // ---------- Session ----------
  String? readSession() => _box.read<String>(keySession);

  Future<void> writeSession(String username) => _box.write(keySession, username);

  Future<void> clearSession() => _box.remove(keySession);

  // ---------- Users ----------
  List<dynamic> readUsers() => _box.read<List>(keyUsers) ?? [];

  Future<void> writeUsers(List<Map<String, dynamic>> users) =>
      _box.write(keyUsers, users);

  // ---------- Tugas ----------
  List<dynamic> readTugas() => _box.read<List>(keyTugas) ?? [];

  Future<void> writeTugas(List<Map<String, dynamic>> tugas) =>
      _box.write(keyTugas, tugas);
}
