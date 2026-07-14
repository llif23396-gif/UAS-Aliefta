import 'package:flutter/material.dart';
import '../models/destinasi_model.dart';
import 'detail_destinasi_screen.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  static const Color _primary = Color(0xFF00897B);

  List<Destinasi> get _wishlist =>
      daftarDestinasi.where((d) => d.rating >= 4.7).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FAF8),
      appBar: AppBar(
        title: const Text('Wishlist ❤️',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: _primary,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _wishlist.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final dest = _wishlist[index];
          return Card(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14)),
            elevation: 2,
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => DetailDestinasiScreen(dest: dest)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: _primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                          child: Text(dest.emoji,
                              style: const TextStyle(fontSize: 30))),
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
                          const SizedBox(height: 4),
                          Row(children: [
                            const Icon(Icons.star,
                                size: 13, color: Colors.amber),
                            const SizedBox(width: 2),
                            Text('${dest.rating}',
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 12)),
                          ]),
                        ],
                      ),
                    ),
                    const Icon(Icons.favorite, color: Colors.red, size: 22),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}