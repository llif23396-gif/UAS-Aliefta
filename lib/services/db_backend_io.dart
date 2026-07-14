// #5 Local Storage (SQLite) - untuk HP / emulator / desktop.
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import '../models/booking_db.dart';
import 'db_backend.dart';

TersimpanBackend createBackend() => SqliteBackend();

class SqliteBackend implements TersimpanBackend {
  Database? _db;

  Future<Database> get _database async {
    _db ??= await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final path = p.join(await getDatabasesPath(), 'travel.db');
    return openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE booking_tersimpan(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        email TEXT NOT NULL,
        phone TEXT NOT NULL,
        destinasi TEXT NOT NULL,
        paket TEXT NOT NULL,
        jumlah INTEGER NOT NULL,
        akomodasi INTEGER NOT NULL,
        waktuSimpan TEXT NOT NULL
      )
    ''');
  }

  @override
  Future<int> tambah(BookingDb booking) async {
    final db = await _database;
    return db.insert('booking_tersimpan', booking.toMap());
  }

  @override
  Future<List<BookingDb>> semua() async {
    final db = await _database;
    final rows = await db.query('booking_tersimpan', orderBy: 'id DESC');
    return rows.map((e) => BookingDb.fromMap(e)).toList();
  }

  @override
  Future<void> hapus(int id) async {
    final db = await _database;
    await db.delete('booking_tersimpan', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<int> jumlah() async {
    final db = await _database;
    final res = await db.rawQuery('SELECT COUNT(*) AS c FROM booking_tersimpan');
    return Sqflite.firstIntValue(res) ?? 0;
  }
}
