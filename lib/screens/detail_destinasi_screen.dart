// ============================================================
// SCREEN 4: Detail Destinasi Screen
// Widget: SliverAppBar, TabBar, ListView.separated, Card, Chip
// Navigation: Dibuka dari HomeScreen via Navigator.push
// ============================================================

import 'package:flutter/material.dart';
import '../models/destinasi_model.dart';

class DetailDestinasiScreen extends StatefulWidget {
  final Destinasi dest;
  const DetailDestinasiScreen({super.key, required this.dest});

  @override
  State<DetailDestinasiScreen> createState() =>
      _DetailDestinasiScreenState();
}

class _DetailDestinasiScreenState extends State<DetailDestinasiScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  bool _isWishlist = false;

  static const Color _primary = Color(0xFF00897B);

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dest = widget.dest;

    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (_, __) => [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: _primary,
            foregroundColor: Colors.white,
            actions: [
              IconButton(
                icon: Icon(
                  _isWishlist ? Icons.favorite : Icons.favorite_border,
                  color: _isWishlist ? Colors.red : Colors.white,
                ),
                onPressed: () {
                  setState(() => _isWishlist = !_isWishlist);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(_isWishlist
                        ? '${dest.nama} ditambahkan ke wishlist!'
                        : 'Dihapus dari wishlist'),
                    duration: const Duration(seconds: 1),
                  ));
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF00897B), Color(0xFF26C6DA)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 48),
                    Text(dest.emoji,
                        style: const TextStyle(fontSize: 80)),
                    const SizedBox(height: 8),
                    Text(dest.nama,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.location_on,
                            color: Colors.white70, size: 14),
                        const SizedBox(width: 4),
                        Text(dest.lokasi,
                            style: const TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
        body: Column(
          children: [
            // Info cepat
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _infoCol(Icons.star, '${dest.rating}', 'Rating',
                      Colors.amber),
                  _divV(),
                  _infoCol(
                      Icons.attach_money,
                      dest.hargaTiket == 0
                          ? 'Gratis'
                          : 'Rp ${dest.hargaTiket.toInt()}rb',
                      'Tiket',
                      _primary),
                  _divV(),
                  _infoCol(Icons.access_time, dest.jamBuka, 'Jam Buka',
                      _primary),
                  _divV(),
                  _infoCol(Icons.category, dest.kategori, 'Kategori',
                      _primary),
                ],
              ),
            ),

            // TabBar
            TabBar(
              controller: _tabCtrl,
              labelColor: _primary,
              unselectedLabelColor: Colors.grey,
              indicatorColor: _primary,
              tabs: const [
                Tab(text: '📝 Info'),
                Tab(text: '🏕️ Fasilitas'),
                Tab(text: '💡 Tips'),
              ],
            ),

            Expanded(
              child: TabBarView(
                controller: _tabCtrl,
                children: [
                  // Tab 1: Deskripsi
                  SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(dest.deskripsi,
                            style: const TextStyle(
                                fontSize: 14, height: 1.6)),
                        const SizedBox(height: 24),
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
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (_) => AlertDialog(
                                  title: const Text('🎉 Segera Booking!'),
                                  content: Text(
                                      'Pergi ke tab Booking untuk memesan perjalanan ke ${dest.nama}!'),
                                  actions: [
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor: _primary,
                                          foregroundColor: Colors.white),
                                      onPressed: () =>
                                          Navigator.pop(context),
                                      child: const Text('OK'),
                                    )
                                  ],
                                ),
                              );
                            },
                            icon: const Icon(Icons.flight_takeoff),
                            label: const Text('Book Sekarang!',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Tab 2: Fasilitas (ListView.separated)
                  ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: dest.fasilitas.length,
                    separatorBuilder: (_, __) =>
                        const Divider(height: 1, indent: 44),
                    itemBuilder: (_, i) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: _primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.check,
                                color: _primary, size: 18),
                          ),
                          const SizedBox(width: 12),
                          Text(dest.fasilitas[i],
                              style: const TextStyle(fontSize: 14)),
                        ],
                      ),
                    ),
                  ),

                  // Tab 3: Tips (ListView.separated)
                  ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: dest.tips.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: 10),
                    itemBuilder: (_, i) => Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                color: _primary,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text('${i + 1}',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold)),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(dest.tips[i],
                                  style: const TextStyle(
                                      fontSize: 14, height: 1.4)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCol(IconData icon, String val, String label, Color color) =>
      Column(children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 3),
        Text(val,
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 11, color: color)),
        Text(label,
            style: const TextStyle(color: Colors.grey, fontSize: 10)),
      ]);

  Widget _divV() =>
      Container(width: 1, height: 40, color: Colors.grey.shade200);
}