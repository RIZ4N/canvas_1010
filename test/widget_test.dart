import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:canvas_1010/pages/artwork_list_page.dart';
import 'package:canvas_1010/providers/favorite_provider.dart';
import 'package:canvas_1010/services/artwork_service.dart';
import 'package:canvas_1010/services/database_service.dart';

void main() {
  testWidgets('ArtworkListPage menampilkan judul karya dari API palsu', (
    tester,
  ) async {
    // MockClient menggantikan jaringan asli: selalu membalas satu karya palsu.
    final mockClient = MockClient((request) async {
      final body = jsonEncode({
        'data': [
          {
            'id': 1,
            'title': 'Lukisan Palsu',
            'artist_display': 'Pelukis Uji',
            'date_display': '2024',
            'image_id': 'abc123',
          },
        ],
      });
      return http.Response(body, 200);
    });

    await tester.pumpWidget(
      ChangeNotifierProvider<FavoriteProvider>(
        // Tanpa loadFavorites(): test tidak menyentuh database asli.
        create: (_) => FavoriteProvider(DatabaseService()),
        child: MaterialApp(
          home: ArtworkListPage(service: ArtworkService(client: mockClient)),
        ),
      ),
    );

    // Frame pertama: masih loading.
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Tunggu Future selesai, lalu grid tampil dengan judul karya palsu.
    await tester.pump();
    await tester.pump();

    expect(find.text('Lukisan Palsu'), findsOneWidget);
  });
}
