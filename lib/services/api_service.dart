// ============================================================
// SERVICE: REST API (#7) + Security API Call (#10)
// #7  -> data destinasi/kota publik dari Open-Meteo Geocoding API.
//        API ini mendukung CORS sehingga AMAN dipanggil dari Flutter Web
//        (tanpa error "Failed to fetch").
// #10 -> pemanggilan API memakai header Authorization Bearer token.
// ============================================================
import 'dart:convert';
import 'package:http/http.dart' as http;

// Hasil pencarian destinasi/kota dari REST API publik.
class DestinasiOnline {
  final String nama;
  final String negara;
  final String wilayah;
  final double latitude;
  final double longitude;
  final int populasi;

  DestinasiOnline({
    required this.nama,
    required this.negara,
    required this.wilayah,
    required this.latitude,
    required this.longitude,
    required this.populasi,
  });

  factory DestinasiOnline.fromJson(Map<String, dynamic> j) {
    return DestinasiOnline(
      nama: (j['name'] ?? '-').toString(),
      negara: (j['country'] ?? '-').toString(),
      wilayah: (j['admin1'] ?? '').toString(),
      latitude: (j['latitude'] is num) ? (j['latitude'] as num).toDouble() : 0,
      longitude:
          (j['longitude'] is num) ? (j['longitude'] as num).toDouble() : 0,
      populasi: (j['population'] is num) ? (j['population'] as num).toInt() : 0,
    );
  }
}

// Hasil pemanggilan API yang diamankan dengan token.
class HasilApiAman {
  final int statusCode;
  final bool berhasil;
  final String body;
  final String token;

  HasilApiAman({
    required this.statusCode,
    required this.berhasil,
    required this.body,
    required this.token,
  });
}

class ApiService {
  ApiService._();
  static final ApiService instance = ApiService._();

  // #7 REST API - cari destinasi/kota berdasarkan nama (Open-Meteo Geocoding).
  // Contoh: https://geocoding-api.open-meteo.com/v1/search?name=Bali&count=15
  Future<List<DestinasiOnline>> cariDestinasi(String query) async {
    final q = query.trim().isEmpty ? 'Jakarta' : query.trim();
    final uri = Uri.https(
      'geocoding-api.open-meteo.com',
      '/v1/search',
      {'name': q, 'count': '15', 'language': 'id', 'format': 'json'},
    );
    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception('Gagal memuat data (kode ${res.statusCode})');
    }
    final Map<String, dynamic> data =
        jsonDecode(res.body) as Map<String, dynamic>;
    final list = data['results'];
    if (list is! List) return []; // tidak ada hasil -> daftar kosong
    return list
        .map((e) => DestinasiOnline.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // #10 Security API Call - token rahasia (tidak dibagikan ke publik).
  static const String _token = 'TRAVEL-SECRET-2301111110001';

  // #10 GET ke endpoint yang butuh Bearer token.
  Future<HasilApiAman> panggilApiAman({required bool pakaiToken}) async {
    final uri = Uri.https('httpbin.org', '/bearer');
    final res = await http.get(
      uri,
      headers: pakaiToken ? {'Authorization': 'Bearer $_token'} : {},
    );
    return HasilApiAman(
      statusCode: res.statusCode,
      berhasil: res.statusCode == 200,
      body: res.body,
      token: _token,
    );
  }
}
