/// Model data akun mahasiswa yang tersimpan secara lokal di perangkat.
class UserModel {
  String username;
  String password;
  String nama;
  String nim;
  String prodi;
  String? fotoProfil; // path asset lokal, opsional

  UserModel({
    required this.username,
    required this.password,
    required this.nama,
    required this.nim,
    required this.prodi,
    this.fotoProfil,
  });

  Map<String, dynamic> toJson() => {
        'username': username,
        'password': password,
        'nama': nama,
        'nim': nim,
        'prodi': prodi,
        'fotoProfil': fotoProfil,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        username: json['username'] as String,
        password: json['password'] as String,
        nama: (json['nama'] ?? '') as String,
        nim: (json['nim'] ?? '') as String,
        prodi: (json['prodi'] ?? '') as String,
        fotoProfil: json['fotoProfil'] as String?,
      );
}
