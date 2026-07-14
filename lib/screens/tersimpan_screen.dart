// ============================================================
// SCREEN: Booking Tersimpan (#5 Local Storage + #4 ListView)
// Menampilkan booking yang disimpan pengguna lewat tab Booking.
// Data dibaca dari SQLite (HP/desktop) atau localStorage (Web).
// ============================================================

import 'package:flutter/material.dart';
import '../models/booking_db.dart';
import '../services/db_service.dart';

class TersimpanScreen extends StatefulWidget {
  const TersimpanScreen({super.key});

  @override
  State<TersimpanScreen> createState() => _TersimpanScreenState();
}

class _TersimpanScreenState extends State<TersimpanScreen> {
  static const Color _primary = Color(0xFF00897B);
  Future<List<BookingDb>>? _future;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  void _muat() {
    // Kerjakan pemanggilan async DI LUAR setState, lalu simpan Future-nya
    // secara sinkron di dalam setState (setState tidak boleh mengembalikan Future).
    final future = DbService.instance.semua();
    setState(() {
      _future = future;
    });
  }

  Future<void> _hapus(int id) async {
    await DbService.instance.hapus(id);
    _muat();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Booking dihapus.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FAF8),
      appBar: AppBar(
        title: const Text('Booking Saya',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: _primary,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: _muat,
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat ulang',
          ),
        ],
      ),
      body: FutureBuilder<List<BookingDb>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text('Error: ${snap.error}'));
          }
          final data = snap.data ?? [];
          if (data.isEmpty) return _emptyState();
          return RefreshIndicator(
            onRefresh: () async => _muat(),
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) => _card(data[i]),
            ),
          );
        },
      ),
    );
  }

  Widget _card(BookingDb b) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text('✈️', style: TextStyle(fontSize: 22)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(b.destinasi,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: b.id == null ? null : () => _hapus(b.id!),
                ),
              ],
            ),
            const SizedBox(height: 4),
            _baris(Icons.card_travel, b.paket),
            _baris(Icons.person, b.nama),
            _baris(Icons.people, '${b.jumlah} peserta'),
            _baris(Icons.hotel,
                b.akomodasi ? 'Termasuk akomodasi hotel' : 'Tanpa akomodasi'),
            _baris(Icons.email, b.email),
          ],
        ),
      ),
    );
  }

  Widget _baris(IconData icon, String teks) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Icon(icon, size: 14, color: Colors.grey),
          const SizedBox(width: 6),
          Expanded(
            child: Text(teks,
                style: const TextStyle(fontSize: 13, color: Colors.black87)),
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('🗺️', style: TextStyle(fontSize: 64)),
          const SizedBox(height: 16),
          const Text('Belum ada booking tersimpan',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(
            'Buka tab "Booking" untuk memesan perjalanan.\n'
            'Data akan tetap ada walau aplikasi ditutup.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}
