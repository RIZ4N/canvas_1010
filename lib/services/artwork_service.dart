import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/artwork.dart';

/// Service untuk mengambil data karya seni dari Art Institute of Chicago API.
/// Semua kode HTTP ada di sini, terpisah dari widget.
class ArtworkService {
  static const String _baseUrl = 'https://api.artic.edu/api/v1';
  static const String _fields = 'id,title,artist_display,date_display,image_id';

  final http.Client _client;

  /// [client] bisa diganti client palsu (mock) saat pengujian.
  ArtworkService({http.Client? client}) : _client = client ?? http.Client();

  /// Mengambil 20 karya pada halaman [page], hanya yang punya gambar.
  Future<List<Artwork>> fetchArtworks({int page = 1}) async {
    final url = Uri.parse(
      '$_baseUrl/artworks?page=$page&limit=20&fields=$_fields',
    );

    final response = await _client
        .get(url, headers: {'AIC-User-Agent': 'canvas_1010'})
        .timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Gagal memuat data (kode ${response.statusCode})');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final data = body['data'] as List<dynamic>;

    return data
        .map((item) => Artwork.fromJson(item as Map<String, dynamic>))
        .where((artwork) => artwork.imageId != null)
        .toList();
  }
}
