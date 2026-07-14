// #5 Local Storage - model booking wisata yang disimpan permanen.

class BookingDb {
  final int? id;
  final String nama;
  final String email;
  final String phone;
  final String destinasi;
  final String paket;
  final int jumlah;
  final bool akomodasi;
  final String waktuSimpan;

  BookingDb({
    this.id,
    required this.nama,
    required this.email,
    required this.phone,
    required this.destinasi,
    required this.paket,
    this.jumlah = 1,
    this.akomodasi = false,
    required this.waktuSimpan,
  });

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'nama': nama,
        'email': email,
        'phone': phone,
        'destinasi': destinasi,
        'paket': paket,
        'jumlah': jumlah,
        'akomodasi': akomodasi ? 1 : 0,
        'waktuSimpan': waktuSimpan,
      };

  factory BookingDb.fromMap(Map<String, Object?> m) => BookingDb(
        id: m['id'] as int?,
        nama: (m['nama'] ?? '') as String,
        email: (m['email'] ?? '') as String,
        phone: (m['phone'] ?? '') as String,
        destinasi: (m['destinasi'] ?? '') as String,
        paket: (m['paket'] ?? '') as String,
        jumlah: (m['jumlah'] ?? 1) as int,
        akomodasi: ((m['akomodasi'] ?? 0) as int) == 1,
        waktuSimpan: (m['waktuSimpan'] ?? '') as String,
      );
}
