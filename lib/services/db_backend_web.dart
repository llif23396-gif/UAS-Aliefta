// #5 Local Storage - untuk Web (browser) memakai localStorage.
// Tidak butuh file WASM / perintah setup apa pun.
import 'dart:convert';
import 'dart:html' as html;
import '../models/booking_db.dart';
import 'db_backend.dart';

TersimpanBackend createBackend() => WebBackend();

class WebBackend implements TersimpanBackend {
  static const String _key = 'travel_booking';
  static const String _seqKey = 'travel_booking_seq';

  List<Map<String, Object?>> _load() {
    final raw = html.window.localStorage[_key];
    if (raw == null || raw.isEmpty) return <Map<String, Object?>>[];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((e) => Map<String, Object?>.from(e as Map)).toList();
  }

  void _save(List<Map<String, Object?>> rows) {
    html.window.localStorage[_key] = jsonEncode(rows);
  }

  int _nextId() {
    final cur = int.tryParse(html.window.localStorage[_seqKey] ?? '0') ?? 0;
    final next = cur + 1;
    html.window.localStorage[_seqKey] = next.toString();
    return next;
  }

  @override
  Future<int> tambah(BookingDb booking) async {
    final rows = _load();
    final id = _nextId();
    final map = booking.toMap();
    map['id'] = id;
    rows.add(map);
    _save(rows);
    return id;
  }

  @override
  Future<List<BookingDb>> semua() async {
    final rows = _load();
    rows.sort((a, b) => ((b['id'] ?? 0) as int).compareTo((a['id'] ?? 0) as int));
    return rows.map((e) => BookingDb.fromMap(e)).toList();
  }

  @override
  Future<void> hapus(int id) async {
    final rows = _load();
    rows.removeWhere((r) => ((r['id'] ?? 0) as int) == id);
    _save(rows);
  }

  @override
  Future<int> jumlah() async {
    return _load().length;
  }
}
