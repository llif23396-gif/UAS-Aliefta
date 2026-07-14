// ============================================================
// SCREEN 6: Booking Screen - FORM Pemesanan Wisata
// Widget: Form, TextFormField, DropdownButtonFormField,
//         ElevatedButton, OutlinedButton, Switch, Validator
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/booking_db.dart';
import '../services/db_service.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _jumlahController = TextEditingController();

  String _selectedDestinasi = 'Pantai Kuta';
  String _selectedPaket = 'Paket 1 Hari';
  bool _includeAkomodasi = false;
  bool _isLoading = false;

  static const Color _primary = Color(0xFF00897B);

  final List<String> _destinasiOptions = [
    'Pantai Kuta', 'Candi Borobudur', 'Raja Ampat',
    'Gunung Bromo', 'Danau Toba', 'Komodo Island',
    'Tanah Lot', 'Labuan Bajo',
  ];

  final List<String> _paketOptions = [
    'Paket 1 Hari', 'Paket 2 Hari 1 Malam',
    'Paket 3 Hari 2 Malam', 'Paket 5 Hari 4 Malam',
  ];

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _jumlahController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('⚠️ Lengkapi semua data booking!'),
            backgroundColor: Colors.red),
      );
      return;
    }
    setState(() => _isLoading = true);
    // #5 Simpan booking ke penyimpanan lokal (SQLite di HP/desktop,
    // localStorage di Web). Data tetap ada walau aplikasi ditutup.
    try {
      await DbService.instance.tambah(BookingDb(
        nama: _namaController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        destinasi: _selectedDestinasi,
        paket: _selectedPaket,
        jumlah: int.tryParse(_jumlahController.text.trim()) ?? 1,
        akomodasi: _includeAkomodasi,
        waktuSimpan: DateTime.now().toIso8601String(),
      ));
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menyimpan: $e')),
        );
      }
    }
    setState(() => _isLoading = false);
    if (mounted) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('🎉 Booking Berhasil!'),
          content: Text(
            'Booking ke ${_selectedDestinasi} (${_selectedPaket}) '
            'atas nama ${_namaController.text} berhasil!\n\n'
            'Tim kami akan menghubungi kamu di ${_emailController.text}.',
          ),
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: _primary, foregroundColor: Colors.white),
              onPressed: () {
                Navigator.pop(context);
                _reset();
              },
              child: const Text('Sip!'),
            ),
          ],
        ),
      );
    }
  }

  void _reset() {
    _formKey.currentState?.reset();
    _namaController.clear();
    _emailController.clear();
    _phoneController.clear();
    _jumlahController.clear();
    setState(() {
      _selectedDestinasi = 'Pantai Kuta';
      _selectedPaket = 'Paket 1 Hari';
      _includeAkomodasi = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FAF8),
      appBar: AppBar(
        title: const Text('Booking Perjalanan ✈️',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: _primary,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // ── Data Pemesan ────────────────────────────────────
              _sectionCard('👤 Data Pemesan', [
                _label('Nama Lengkap *'),
                TextFormField(
                  controller: _namaController,
                  textCapitalization: TextCapitalization.words,
                  decoration: _deco('Nama sesuai KTP', Icons.person),
                  validator: (v) => v == null || v.trim().isEmpty
                      ? 'Nama wajib diisi'
                      : null,
                ),
                const SizedBox(height: 12),
                _label('Email *'),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: _deco('nama@email.com', Icons.email),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Email wajib diisi';
                    if (!v.contains('@')) return 'Format email tidak valid';
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                _label('Nomor HP *'),
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: _deco('08xxxxxxxxxx', Icons.phone),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Nomor HP wajib diisi';
                    if (v.length < 10) return 'Nomor HP tidak valid';
                    return null;
                  },
                ),
              ]),
              const SizedBox(height: 14),

              // ── Detail Perjalanan ───────────────────────────────
              _sectionCard('🗺️ Detail Perjalanan', [
                _label('Destinasi *'),
                DropdownButtonFormField<String>(
                  value: _selectedDestinasi,
                  decoration: _deco('Pilih destinasi', Icons.place),
                  items: _destinasiOptions
                      .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                      .toList(),
                  onChanged: (v) =>
                      setState(() => _selectedDestinasi = v!),
                ),
                const SizedBox(height: 12),
                _label('Paket Wisata *'),
                DropdownButtonFormField<String>(
                  value: _selectedPaket,
                  decoration: _deco('Pilih paket', Icons.card_travel),
                  items: _paketOptions
                      .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedPaket = v!),
                ),
                const SizedBox(height: 12),
                _label('Jumlah Peserta *'),
                TextFormField(
                  controller: _jumlahController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: _deco('Contoh: 2', Icons.people),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Jumlah wajib diisi';
                    final n = int.tryParse(v);
                    if (n == null || n < 1) return 'Minimal 1 peserta';
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                // Switch Widget
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Termasuk Akomodasi Hotel?',
                        style: TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600)),
                    Switch(
                      value: _includeAkomodasi,
                      activeColor: _primary,
                      onChanged: (v) =>
                          setState(() => _includeAkomodasi = v),
                    ),
                  ],
                ),
                if (_includeAkomodasi)
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: _primary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.hotel, color: Color(0xFF00897B), size: 16),
                        SizedBox(width: 8),
                        Text('Akomodasi hotel akan disertakan',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xFF00897B))),
                      ],
                    ),
                  ),
              ]),
              const SizedBox(height: 24),

              // ── Tombol Submit ───────────────────────────────────
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: _isLoading ? null : _submit,
                  icon: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2))
                      : const Icon(Icons.flight_takeoff),
                  label: Text(
                    _isLoading ? 'Memproses...' : 'Booking Sekarang!',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _primary,
                    side: const BorderSide(color: _primary),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: _reset,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset Form'),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionCard(String title, List<Widget> children) => Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: _primary)),
              const Divider(height: 20),
              ...children,
            ],
          ),
        ),
      );

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(text,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.black87)),
      );

  InputDecoration _deco(String hint, IconData icon) => InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
        prefixIcon: Icon(icon, color: _primary, size: 20),
        filled: true,
        fillColor: const Color(0xFFF0FAF8),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFB2DFDB))),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: _primary, width: 2)),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.red)),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      );
}