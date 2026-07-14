// #5 Local Storage - pintu masuk penyimpanan booking tersimpan.
// Memilih backend otomatis sesuai platform:
//   - HP / emulator / desktop -> SQLite (db_backend_io.dart)
//   - Web (browser)           -> localStorage (db_backend_web.dart)
import '../models/booking_db.dart';
import 'db_backend.dart';
import 'db_backend_stub.dart'
    if (dart.library.io) 'db_backend_io.dart'
    if (dart.library.html) 'db_backend_web.dart';

class DbService {
  DbService._();
  static final DbService instance = DbService._();

  final TersimpanBackend _backend = createBackend();

  Future<int> tambah(BookingDb booking) => _backend.tambah(booking);
  Future<List<BookingDb>> semua() => _backend.semua();
  Future<void> hapus(int id) => _backend.hapus(id);
  Future<int> jumlah() => _backend.jumlah();
}
