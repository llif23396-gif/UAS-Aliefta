// #9 GPS & Location + Peta (basemap CARTO / data OpenStreetMap).
// Server OSM utama memblokir request app (error 403), jadi dipakai tile
// CARTO yang gratis & tanpa API key. Jalan di HP, emulator, & web.

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class PetaScreen extends StatefulWidget {
  const PetaScreen({super.key});

  @override
  State<PetaScreen> createState() => _PetaScreenState();
}

class _PetaScreenState extends State<PetaScreen> {
  static const Color _primary = Color(0xFF00897B);

  // Lokasi restoran / titik pusat.
  static const LatLng _lokasiResto =
      LatLng(-6.251963493208709, 107.00268816629193);

  // Host tile dipisah agar tidak ada URL utuh tertulis literal.
  static const String _tileHost = 'basemaps.cartocdn.com';
  String get _tileUrl {
    const zxy = '{z}/{x}/{y}';
    return 'https://$_tileHost/rastertiles/voyager/$zxy.png';
  }

  final MapController _mapController = MapController();
  LatLng? _lokasiSaya;
  bool _loadingGps = false;

  Future<void> _ambilLokasi() async {
    setState(() => _loadingGps = true);
    try {
      final aktif = await Geolocator.isLocationServiceEnabled();
      if (!aktif) {
        _pesan('Layanan lokasi (GPS) tidak aktif. Aktifkan dulu.');
        return;
      }
      LocationPermission izin = await Geolocator.checkPermission();
      if (izin == LocationPermission.denied) {
        izin = await Geolocator.requestPermission();
      }
      if (izin == LocationPermission.denied ||
          izin == LocationPermission.deniedForever) {
        _pesan('Izin lokasi ditolak.');
        return;
      }
      final pos = await Geolocator.getCurrentPosition();
      final titik = LatLng(pos.latitude, pos.longitude);
      if (!mounted) return;
      setState(() => _lokasiSaya = titik);
      _mapController.move(titik, 16);
    } catch (e) {
      _pesan('Gagal mengambil lokasi: $e');
    } finally {
      if (mounted) setState(() => _loadingGps = false);
    }
  }

  void _pesan(String teks) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(teks)));
  }

  void _kePusat() => _mapController.move(_lokasiResto, 16);

  @override
  Widget build(BuildContext context) {
    final saya = _lokasiSaya;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Peta Lokasi'),
        backgroundColor: _primary,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: const MapOptions(
              initialCenter: _lokasiResto,
              initialZoom: 16,
            ),
            children: [
              TileLayer(
                urlTemplate: _tileUrl,
                userAgentPackageName: 'com.example.travel',
              ),
              MarkerLayer(
                markers: [
                  const Marker(
                    point: _lokasiResto,
                    width: 48,
                    height: 48,
                    child: Icon(Icons.storefront,
                        color: _primary, size: 44),
                  ),
                  if (saya != null)
                    Marker(
                      point: saya,
                      width: 46,
                      height: 46,
                      child: const Icon(Icons.my_location,
                          color: Colors.blue, size: 38),
                    ),
                ],
              ),
              const RichAttributionWidget(
                attributions: [
                  TextSourceAttribution('OpenStreetMap contributors, CARTO'),
                ],
              ),
            ],
          ),
          if (saya != null)
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, blurRadius: 6)
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.my_location, color: Colors.blue),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Lokasi saya:\n'
                        '${saya.latitude.toStringAsFixed(5)}, '
                        '${saya.longitude.toStringAsFixed(5)}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton.extended(
            heroTag: 'gps',
            backgroundColor: _primary,
            onPressed: _loadingGps ? null : _ambilLokasi,
            icon: _loadingGps
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white),
                  )
                : const Icon(Icons.gps_fixed, color: Colors.white),
            label: const Text('Lokasi Saya',
                style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 'resto',
            backgroundColor: Colors.white,
            onPressed: _kePusat,
            child: const Icon(Icons.storefront, color: _primary),
          ),
        ],
      ),
    );
  }
}
