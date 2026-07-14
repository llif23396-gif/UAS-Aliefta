// #8 Camera (Foto + Video). Jalan di HP, emulator, & web.
// Di desktop image_picker tidak punya kamera bawaan, jadi tombol kamera
// otomatis dialihkan ke galeri supaya tidak error "cameraDelegate".

import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

import '../services/video_factory_io.dart'
    if (dart.library.html) '../services/video_factory_web.dart';

class KameraScreen extends StatefulWidget {
  const KameraScreen({super.key});

  @override
  State<KameraScreen> createState() => _KameraScreenState();
}

class _KameraScreenState extends State<KameraScreen> {
  static const Color _primary = Color(0xFF00897B);
  static const Color _accent = Color(0xFF26A69A);

  final ImagePicker _picker = ImagePicker();
  Uint8List? _fotoBytes;
  VideoPlayerController? _videoController;
  bool _videoSiap = false;

  bool get _kameraDidukung {
    if (kIsWeb) return true;
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  ImageSource _sumberFinal(ImageSource sumber) {
    if (sumber == ImageSource.camera && !_kameraDidukung) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
                'Kamera tidak tersedia di perangkat ini, dialihkan ke galeri.'),
          ),
        );
      }
      return ImageSource.gallery;
    }
    return sumber;
  }

  Future<void> _ambilGambar(ImageSource sumber) async {
    try {
      final XFile? file = await _picker.pickImage(source: _sumberFinal(sumber));
      if (file == null) return;
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() => _fotoBytes = bytes);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal mengambil gambar: $e')),
      );
    }
  }

  Future<void> _ambilVideo(ImageSource sumber) async {
    try {
      final XFile? file = await _picker.pickVideo(
        source: _sumberFinal(sumber),
        maxDuration: const Duration(minutes: 2),
      );
      if (file == null) return;
      await _videoController?.dispose();
      final controller = buatVideoController(file);
      await controller.initialize();
      await controller.setLooping(true);
      await controller.play();
      if (!mounted) {
        controller.dispose();
        return;
      }
      setState(() {
        _videoController = controller;
        _videoSiap = true;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal mengambil video: $e')),
      );
    }
  }

  void _hapusVideo() {
    _videoController?.dispose();
    setState(() {
      _videoController = null;
      _videoSiap = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final vc = _videoController;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kamera'),
        backgroundColor: _primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // ---------- FOTO ----------
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Foto',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(
                color: const Color(0xFFE0F2F1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade300),
              ),
              clipBehavior: Clip.antiAlias,
              child: _fotoBytes == null
                  ? const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.image_outlined,
                              size: 64, color: Colors.grey),
                          SizedBox(height: 8),
                          Text('Belum ada foto',
                              style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    )
                  : Image.memory(_fotoBytes!, fit: BoxFit.cover),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primary,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () => _ambilGambar(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Ambil Foto'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _accent,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () => _ambilGambar(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Galeri'),
                  ),
                ),
              ],
            ),
            if (_fotoBytes != null)
              TextButton.icon(
                onPressed: () => setState(() => _fotoBytes = null),
                icon: const Icon(Icons.delete_outline),
                label: const Text('Hapus Foto'),
              ),
            const Divider(height: 32),
            // ---------- VIDEO ----------
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Video',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade300),
              ),
              clipBehavior: Clip.antiAlias,
              child: (vc != null && _videoSiap)
                  ? GestureDetector(
                      onTap: () => setState(() {
                        vc.value.isPlaying ? vc.pause() : vc.play();
                      }),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          AspectRatio(
                            aspectRatio: vc.value.aspectRatio == 0
                                ? 16 / 9
                                : vc.value.aspectRatio,
                            child: VideoPlayer(vc),
                          ),
                          if (!vc.value.isPlaying)
                            const Icon(Icons.play_circle_fill,
                                size: 56, color: Colors.white70),
                        ],
                      ),
                    )
                  : const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.videocam_outlined,
                              size: 64, color: Colors.grey),
                          SizedBox(height: 8),
                          Text('Belum ada video',
                              style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primary,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () => _ambilVideo(ImageSource.camera),
                    icon: const Icon(Icons.videocam),
                    label: const Text('Rekam Video'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _accent,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () => _ambilVideo(ImageSource.gallery),
                    icon: const Icon(Icons.video_library),
                    label: const Text('Galeri'),
                  ),
                ),
              ],
            ),
            if (vc != null && _videoSiap)
              TextButton.icon(
                onPressed: _hapusVideo,
                icon: const Icon(Icons.delete_outline),
                label: const Text('Hapus Video'),
              ),
          ],
        ),
      ),
    );
  }
}
