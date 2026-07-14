// ============================================================
// SCREEN 3: Home Screen - TravelKu
// Widget: AppBar, TextField, ListView horizontal (filter),
//         GridView.builder (featured), ListView.builder (all)
// Layout: Column → SingleChildScrollView → Column nested
// ============================================================

import 'package:flutter/material.dart';
import '../models/destinasi_model.dart';
import 'detail_destinasi_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';
  String _selectedKat = 'Semua';

  static const Color _primary = Color(0xFF00897B);

  final List<String> _kategori = [
    'Semua', 'Pantai', 'Budaya', 'Bahari', 'Alam', 'Danau'
  ];

  List<Destinasi> get _filtered => daftarDestinasi.where((d) {
        final matchSearch =
            d.nama.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                d.lokasi.toLowerCase().contains(_searchQuery.toLowerCase());
        final matchKat = _selectedKat == 'Semua' || d.kategori == _selectedKat;
        return matchSearch && matchKat;
      }).toList();

  List<Destinasi> get _featured =>
      daftarDestinasi.where((d) => d.rating >= 4.8).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FAF8),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSearch(),
                    _buildFilter(),
                    if (_searchQuery.isEmpty && _selectedKat == 'Semua')
                      _buildFeatured(),
                    _buildAllDestinasi(),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.only(right: 16, bottom: 12),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'ALIEFTA LINTANG WIHANTARI · 2301111110001',
                          style: TextStyle(
                              fontSize: 10, color: Colors.grey.shade400),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF00897B), Color(0xFF26C6DA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Mau Liburan ke Mana? 🗺️',
                    style: TextStyle(color: Colors.white70, fontSize: 13)),
                SizedBox(height: 4),
                Text('Jelajahi Indonesia',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Text('✈️', style: TextStyle(fontSize: 26)),
          ),
        ],
      ),
    );
  }

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: TextField(
        onChanged: (v) => setState(() => _searchQuery = v),
        decoration: InputDecoration(
          hintText: 'Cari destinasi atau kota...',
          prefixIcon: const Icon(Icons.search, color: _primary),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: _primary, width: 2)),
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  Widget _buildFilter() {
    return SizedBox(
      height: 42,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: _kategori.length,
        itemBuilder: (context, index) {
          final kat = _kategori[index];
          final sel = kat == _selectedKat;
          return GestureDetector(
            onTap: () => setState(() => _selectedKat = kat),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: sel ? _primary : Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(kat,
                    style: TextStyle(
                        color: sel ? Colors.white : Colors.grey.shade600,
                        fontWeight:
                            sel ? FontWeight.bold : FontWeight.normal,
                        fontSize: 12)),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeatured() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('🔥 Destinasi Populer',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.82,
            ),
            itemCount: _featured.length,
            itemBuilder: (context, index) {
              final dest = _featured[index];
              return GestureDetector(
                onTap: () => _goDetail(dest),
                child: Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  elevation: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 110,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              _primary.withOpacity(0.7),
                              const Color(0xFF26C6DA).withOpacity(0.5)
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(16)),
                        ),
                        child: Center(
                          child: Text(dest.emoji,
                              style: const TextStyle(fontSize: 52)),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(dest.nama,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis),
                            const SizedBox(height: 3),
                            Row(children: [
                              const Icon(Icons.location_on,
                                  size: 11, color: Colors.grey),
                              const SizedBox(width: 2),
                              Expanded(
                                child: Text(dest.lokasi,
                                    style: const TextStyle(
                                        fontSize: 11, color: Colors.grey),
                                    overflow: TextOverflow.ellipsis),
                              ),
                            ]),
                            const SizedBox(height: 4),
                            Row(children: [
                              const Icon(Icons.star,
                                  size: 13, color: Colors.amber),
                              const SizedBox(width: 2),
                              Text('${dest.rating}',
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.grey)),
                              const Spacer(),
                              Text(
                                dest.hargaTiket == 0
                                    ? 'Gratis'
                                    : 'Rp ${dest.hargaTiket.toInt()}rb',
                                style: TextStyle(
                                    fontSize: 11,
                                    color: _primary,
                                    fontWeight: FontWeight.bold),
                              ),
                            ]),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAllDestinasi() {
    final list = _filtered;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _searchQuery.isEmpty && _selectedKat == 'Semua'
                    ? '🗺️ Semua Destinasi'
                    : '🔍 Hasil Pencarian',
                style: const TextStyle(
                    fontSize: 17, fontWeight: FontWeight.bold),
              ),
              Text('${list.length} tempat',
                  style:
                      const TextStyle(color: Colors.grey, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 12),
          if (list.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Column(children: [
                  Text('😔', style: TextStyle(fontSize: 48)),
                  SizedBox(height: 8),
                  Text('Destinasi tidak ditemukan',
                      style: TextStyle(color: Colors.grey)),
                ]),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: list.length,
              itemBuilder: (context, i) => _buildItem(list[i]),
            ),
        ],
      ),
    );
  }

  Widget _buildItem(Destinasi dest) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => _goDetail(dest),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      _primary.withOpacity(0.15),
                      const Color(0xFF26C6DA).withOpacity(0.1)
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                    child: Text(dest.emoji,
                        style: const TextStyle(fontSize: 32))),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(dest.nama,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15)),
                    const SizedBox(height: 2),
                    Row(children: [
                      const Icon(Icons.location_on,
                          size: 12, color: Colors.grey),
                      const SizedBox(width: 2),
                      Text(dest.lokasi,
                          style: const TextStyle(
                              color: Colors.grey, fontSize: 12)),
                    ]),
                    const SizedBox(height: 5),
                    Row(children: [
                      const Icon(Icons.star, size: 13, color: Colors.amber),
                      const SizedBox(width: 2),
                      Text('${dest.rating}  •  ',
                          style: const TextStyle(
                              fontSize: 12, color: Colors.grey)),
                      Text(
                        dest.hargaTiket == 0
                            ? '🆓 Gratis'
                            : 'Rp ${dest.hargaTiket.toInt()}rb',
                        style: TextStyle(
                            fontSize: 12,
                            color: _primary,
                            fontWeight: FontWeight.bold),
                      ),
                    ]),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios,
                  size: 14, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  void _goDetail(Destinasi dest) {
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => DetailDestinasiScreen(dest: dest)));
  }
}