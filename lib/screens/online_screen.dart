// ============================================================
// SCREEN: Destinasi Online (#7 REST API + #10 Security API Call)
// Tab 1: cari destinasi/kota dari Open-Meteo Geocoding (REST API)
//        -> mendukung CORS, aman dipanggil dari Flutter Web.
// Tab 2: pemanggilan API dengan Bearer token (API aman)
// ============================================================

import 'package:flutter/material.dart';
import '../services/api_service.dart';

const Color _primary = Color(0xFF00897B);

class OnlineScreen extends StatelessWidget {
  const OnlineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF0FAF8),
        appBar: AppBar(
          title: const Text('Destinasi Online',
              style: TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: _primary,
          foregroundColor: Colors.white,
          automaticallyImplyLeading: false,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(text: 'REST API'),
              Tab(text: 'API Aman'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _RestTab(),
            _SecureTab(),
          ],
        ),
      ),
    );
  }
}

// ---------- TAB 1: REST API (Open-Meteo Geocoding) ----------
class _RestTab extends StatefulWidget {
  const _RestTab();

  @override
  State<_RestTab> createState() => _RestTabState();
}

class _RestTabState extends State<_RestTab> {
  final _controller = TextEditingController(text: 'Bali');
  List<DestinasiOnline> _hasil = [];
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _cari();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _cari() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await ApiService.instance.cariDestinasi(_controller.text);
      if (!mounted) return;
      setState(() => _hasil = data);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  onSubmitted: (_) => _cari(),
                  decoration: InputDecoration(
                    hintText: 'Cari kota / destinasi...',
                    prefixIcon: const Icon(Icons.public, color: _primary),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 4),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
                onPressed: _loading ? null : _cari,
                child: const Icon(Icons.search),
              ),
            ],
          ),
        ),
        Expanded(child: _buildBody()),
      ],
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text('Terjadi kesalahan:\n$_error',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red)),
        ),
      );
    }
    if (_hasil.isEmpty) {
      return const Center(child: Text('Destinasi tidak ditemukan.'));
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: _hasil.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, i) {
        final d = _hasil[i];
        final wilayah = d.wilayah.isEmpty ? d.negara : '${d.wilayah}, ${d.negara}';
        return Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          elevation: 2,
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFE0F2F1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.place, color: _primary),
            ),
            title: Text(d.nama,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 3),
                Text(wilayah,
                    style: const TextStyle(fontSize: 12, color: Colors.grey)),
                const SizedBox(height: 2),
                Text(
                  'Koordinat: ${d.latitude.toStringAsFixed(2)}, '
                  '${d.longitude.toStringAsFixed(2)}'
                  '${d.populasi > 0 ? '  \u2022  Populasi: ${d.populasi}' : ''}',
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ---------- TAB 2: Security API Call ----------
class _SecureTab extends StatefulWidget {
  const _SecureTab();

  @override
  State<_SecureTab> createState() => _SecureTabState();
}

class _SecureTabState extends State<_SecureTab> {
  HasilApiAman? _hasil;
  bool _loading = false;

  Future<void> _panggil(bool pakaiToken) async {
    setState(() => _loading = true);
    try {
      final r = await ApiService.instance.panggilApiAman(pakaiToken: pakaiToken);
      if (!mounted) return;
      setState(() => _hasil = r);
    } catch (e) {
      if (!mounted) return;
      setState(() => _hasil = HasilApiAman(
            statusCode: -1,
            berhasil: false,
            body: e.toString(),
            token: '-',
          ));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            color: const Color(0xFFE0F2F1),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: const Padding(
              padding: EdgeInsets.all(14),
              child: Text(
                'Uji pemanggilan API yang membutuhkan token rahasia '
                '(Authorization: Bearer). Tanpa token, server menolak (401). '
                'Dengan token, permintaan diterima (200).',
                style: TextStyle(fontSize: 13),
              ),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: _primary,
              padding: const EdgeInsets.all(14),
            ),
            onPressed: _loading ? null : () => _panggil(false),
            icon: const Icon(Icons.lock_open),
            label: const Text('Panggil TANPA Token'),
          ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: _primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.all(14),
            ),
            onPressed: _loading ? null : () => _panggil(true),
            icon: const Icon(Icons.lock),
            label: const Text('Panggil DENGAN Token'),
          ),
          const SizedBox(height: 20),
          if (_loading) const Center(child: CircularProgressIndicator()),
          if (!_loading && _hasil != null) _buildHasil(_hasil!),
        ],
      ),
    );
  }

  Widget _buildHasil(HasilApiAman r) {
    final warna = r.berhasil ? Colors.green : Colors.red;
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
                Icon(r.berhasil ? Icons.check_circle : Icons.cancel,
                    color: warna),
                const SizedBox(width: 8),
                Text('Status: ${r.statusCode}',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: warna)),
              ],
            ),
            const Divider(height: 20),
            Text('Token dipakai: ${r.token}',
                style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 8),
            const Text('Respons server:',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
            const SizedBox(height: 4),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF263238),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                r.body,
                style: const TextStyle(
                    color: Colors.greenAccent,
                    fontFamily: 'monospace',
                    fontSize: 11),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
