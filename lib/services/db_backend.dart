// #5 Local Storage - kontrak umum penyimpanan booking tersimpan.
// Lintas platform: SQLite (HP/desktop) & localStorage (Web).
import '../models/booking_db.dart';

abstract class TersimpanBackend {
  Future<int> tambah(BookingDb booking);
  Future<List<BookingDb>> semua();
  Future<void> hapus(int id);
  Future<int> jumlah();
}
