/// Model data untuk satu item tugas / progress skripsi.
/// Mendukung tugas kuliah harian, tugas besar, UTS/UAS, sampai tahapan skripsi (TA).
class TugasModel {
  String id;
  String judul;
  String deskripsi;
  String kategori; // Tugas Harian, Tugas Besar, UTS/UAS, Skripsi/TA
  String prioritas; // Rendah, Sedang, Tinggi
  String status; // Belum, Proses, Selesai
  DateTime deadline;
  DateTime createdAt;

  TugasModel({
    required this.id,
    required this.judul,
    required this.deskripsi,
    required this.kategori,
    required this.prioritas,
    required this.status,
    required this.deadline,
    required this.createdAt,
  });

  bool get isSelesai => status == 'Selesai';

  bool get isTerlambat => !isSelesai && deadline.isBefore(DateTime.now());

  /// Sisa hari sampai deadline (bisa negatif jika sudah lewat).
  int get sisaHari {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final due = DateTime(deadline.year, deadline.month, deadline.day);
    return due.difference(today).inDays;
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'judul': judul,
        'deskripsi': deskripsi,
        'kategori': kategori,
        'prioritas': prioritas,
        'status': status,
        'deadline': deadline.toIso8601String(),
        'createdAt': createdAt.toIso8601String(),
      };

  factory TugasModel.fromJson(Map<String, dynamic> json) => TugasModel(
        id: json['id'] as String,
        judul: json['judul'] as String,
        deskripsi: (json['deskripsi'] ?? '') as String,
        kategori: json['kategori'] as String,
        prioritas: (json['prioritas'] ?? 'Sedang') as String,
        status: json['status'] as String,
        deadline: DateTime.parse(json['deadline'] as String),
        createdAt: DateTime.parse(json['createdAt'] as String),
      );

  TugasModel copyWith({
    String? judul,
    String? deskripsi,
    String? kategori,
    String? prioritas,
    String? status,
    DateTime? deadline,
  }) {
    return TugasModel(
      id: id,
      judul: judul ?? this.judul,
      deskripsi: deskripsi ?? this.deskripsi,
      kategori: kategori ?? this.kategori,
      prioritas: prioritas ?? this.prioritas,
      status: status ?? this.status,
      deadline: deadline ?? this.deadline,
      createdAt: createdAt,
    );
  }
}

/// Daftar kategori tugas yang tersedia di seluruh aplikasi.
const List<String> kDaftarKategori = [
  'Tugas Harian',
  'Tugas Besar',
  'UTS/UAS',
  'Skripsi/TA',
];

const List<String> kDaftarStatus = ['Belum', 'Proses', 'Selesai'];

const List<String> kDaftarPrioritas = ['Rendah', 'Sedang', 'Tinggi'];
