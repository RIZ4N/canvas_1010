import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:canvas_1010/services/artwork_service.dart';

void main() {
  test('status 200 mengembalikan karya yang punya gambar saja', () async {
    // MockClient menggantikan jaringan asli.
    final client = MockClient((request) async {
      final body = jsonEncode({
        'data': [
          {'id': 1, 'title': 'Bergambar', 'image_id': 'abc'},
          {'id': 2, 'title': 'Tanpa gambar', 'image_id': null},
        ],
      });
      return http.Response(body, 200);
    });

    final artworks = await ArtworkService(client: client).fetchArtworks();

    expect(artworks.length, 1);
    expect(artworks.first.title, 'Bergambar');
  });

  test('query tidak kosong memanggil /artworks/search dengan q', () async {
    late Uri calledUrl;
    final client = MockClient((request) async {
      calledUrl = request.url;
      return http.Response(jsonEncode({'data': []}), 200);
    });

    await ArtworkService(client: client).fetchArtworks(query: 'van gogh');

    expect(calledUrl.path, '/api/v1/artworks/search');
    expect(calledUrl.queryParameters['q'], 'van gogh');
    expect(calledUrl.queryParameters['limit'], '20');
  });

  test('status selain 200 melempar Exception', () async {
    final client = MockClient((request) async => http.Response('error', 500));

    expect(
      ArtworkService(client: client).fetchArtworks(),
      throwsA(isA<Exception>()),
    );
  });
}
