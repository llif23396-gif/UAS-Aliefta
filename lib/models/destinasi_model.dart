// ============================================================
// MODEL: Destinasi
// Merepresentasikan satu destinasi wisata
// ============================================================

class Destinasi {
  final int id;
  final String nama;
  final String lokasi;
  final String kategori;
  final String deskripsi;
  final double hargaTiket; // dalam ribuan rupiah
  final double rating;
  final String emoji;
  final List<String> fasilitas;
  final List<String> tips;
  final String jamBuka;

  const Destinasi({
    required this.id,
    required this.nama,
    required this.lokasi,
    required this.kategori,
    required this.deskripsi,
    required this.hargaTiket,
    required this.rating,
    required this.emoji,
    required this.fasilitas,
    required this.tips,
    required this.jamBuka,
  });
}

// ============================================================
// DATA DUMMY: Daftar Destinasi Wisata Indonesia
// ============================================================
final List<Destinasi> daftarDestinasi = [
  const Destinasi(
    id: 1,
    nama: 'Pantai Kuta',
    lokasi: 'Bali',
    kategori: 'Pantai',
    deskripsi: 'Pantai ikonik Bali dengan pasir putih, ombak yang bagus untuk surfing, dan sunset yang memukau.',
    hargaTiket: 0,
    rating: 4.5,
    emoji: '🏖️',
    jamBuka: '24 Jam',
    fasilitas: ['Parkir luas', 'Toilet umum', 'Penyewaan surfboard', 'Restoran tepi pantai', 'Penginapan sekitar'],
    tips: ['Datang sore untuk melihat sunset', 'Hati-hati barang bawaan', 'Bawa sunscreen', 'Coba surfing untuk pemula'],
  ),
  const Destinasi(
    id: 2,
    nama: 'Candi Borobudur',
    lokasi: 'Magelang, Jawa Tengah',
    kategori: 'Budaya',
    deskripsi: 'Candi Buddha terbesar di dunia, warisan UNESCO, dibangun pada abad ke-8 oleh Dinasti Syailendra.',
    hargaTiket: 50,
    rating: 4.9,
    emoji: '🏛️',
    jamBuka: '06:00 - 17:00',
    fasilitas: ['Pemandu wisata', 'Museum', 'Toko souvenir', 'Restoran', 'Area parkir'],
    tips: ['Datang pagi hari untuk sunrise', 'Gunakan pakaian sopan', 'Beli tiket online lebih hemat', 'Bawa air minum'],
  ),
  const Destinasi(
    id: 3,
    nama: 'Raja Ampat',
    lokasi: 'Papua Barat',
    kategori: 'Bahari',
    deskripsi: 'Surga bawah laut dengan keanekaragaman hayati tertinggi di dunia, ideal untuk snorkeling dan diving.',
    hargaTiket: 1000,
    rating: 5.0,
    emoji: '🤿',
    jamBuka: '08:00 - 17:00',
    fasilitas: ['Resort dan homestay', 'Penyewaan perahu', 'Instruktur diving', 'Snorkeling gear'],
    tips: ['Kunjungi April-Oktober (musim kemarau)', 'Bawa uang tunai, ATM terbatas', 'Jaga kebersihan laut', 'Bawa obat anti mabuk laut'],
  ),
  const Destinasi(
    id: 4,
    nama: 'Gunung Bromo',
    lokasi: 'Jawa Timur',
    kategori: 'Alam',
    deskripsi: 'Gunung berapi aktif di Taman Nasional Bromo Tengger Semeru, terkenal dengan lautan pasirnya yang dramatis.',
    hargaTiket: 220,
    rating: 4.8,
    emoji: '🌋',
    jamBuka: '00:00 - 24:00',
    fasilitas: ['Jeep sewa', 'Kuda sewa', 'Hotel sekitar', 'Pemandu wisata', 'Warung makan'],
    tips: ['Berangkat subuh untuk sunrise', 'Pakai jaket tebal', 'Bawa masker debu', 'Sewa jeep dari malam'],
  ),
  const Destinasi(
    id: 5,
    nama: 'Danau Toba',
    lokasi: 'Sumatera Utara',
    kategori: 'Danau',
    deskripsi: 'Danau vulkanik terbesar di dunia sekaligus danau terdalam di Asia Tenggara, dengan Pulau Samosir di tengahnya.',
    hargaTiket: 20,
    rating: 4.7,
    emoji: '🏔️',
    jamBuka: '24 Jam',
    fasilitas: ['Ferry ke Pulau Samosir', 'Hotel dan villa', 'Restoran', 'Persewaan motor', 'Pertunjukan budaya Batak'],
    tips: ['Kunjungi Pulau Samosir', 'Coba kuliner Batak', 'Beli ulos (kain khas)', 'Hindari musim hujan'],
  ),
  const Destinasi(
    id: 6,
    nama: 'Komodo Island',
    lokasi: 'Nusa Tenggara Timur',
    kategori: 'Alam',
    deskripsi: 'Taman Nasional UNESCO tempat hidup komodo, kadal terbesar di dunia, dengan pantai pink yang langka.',
    hargaTiket: 150,
    rating: 4.9,
    emoji: '🦎',
    jamBuka: '08:00 - 16:00',
    fasilitas: ['Pemandu wajib', 'Kapal wisata', 'Snorkeling', 'Penginapan di Labuan Bajo'],
    tips: ['Wajib didampingi ranger', 'Jaga jarak dari komodo', 'Kunjungi Pantai Pink', 'Bawa kamera underwater'],
  ),
  const Destinasi(
    id: 7,
    nama: 'Tanah Lot',
    lokasi: 'Bali',
    kategori: 'Budaya',
    deskripsi: 'Pura Hindu yang berdiri di atas batu karang di tepi laut, salah satu ikon pariwisata Bali yang paling terkenal.',
    hargaTiket: 60,
    rating: 4.6,
    emoji: '🏯',
    jamBuka: '07:00 - 19:00',
    fasilitas: ['Area parkir', 'Toko souvenir', 'Restoran', 'Toilet', 'Area foto'],
    tips: ['Datang saat air surut untuk berjalan ke pura', 'Sunset di sini sangat indah', 'Pakai sarung saat masuk area pura'],
  ),
  const Destinasi(
    id: 8,
    nama: 'Labuan Bajo',
    lokasi: 'Nusa Tenggara Timur',
    kategori: 'Bahari',
    deskripsi: 'Kota pelabuhan yang menjadi gerbang menuju Taman Nasional Komodo, dengan pemandangan sunset yang spektakuler.',
    hargaTiket: 0,
    rating: 4.7,
    emoji: '⛵',
    jamBuka: '24 Jam',
    fasilitas: ['Pelabuhan', 'Hotel berbagai kelas', 'Restoran seafood', 'Agen tour', 'Penyewaan perahu'],
    tips: ['Base camp terbaik ke Komodo', 'Coba seafood segar di pelabuhan', 'Naik bukit Sylvia untuk sunset', 'Book tour jauh hari'],
  ),
];