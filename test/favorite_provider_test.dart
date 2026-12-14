import 'package:flutter_test/flutter_test.dart';

import 'package:canvas_1010/models/artwork.dart';
import 'package:canvas_1010/providers/favorite_provider.dart';
import 'package:canvas_1010/services/database_service.dart';

/// Database palsu: menyimpan favorit di list memori, bukan sqflite.
class FakeDatabaseService implements DatabaseService {
  final List<Artwork> saved = [];

  @override
  Future<List<Artwork>> getFavorites() async => List.of(saved);

  @override
  Future<void> insertFavorite(Artwork artwork) async {
    saved.removeWhere((item) => item.id == artwork.id);
    saved.add(artwork);
  }

  @override
  Future<void> deleteFavorite(int id) async {
    saved.removeWhere((item) => item.id == id);
  }
}

void main() {
  const artwork = Artwork(id: 1, title: 'A', artist: 'B', date: 'C');

  late FakeDatabaseService fakeDb;
  late FavoriteProvider provider;

  setUp(() {
    fakeDb = FakeDatabaseService();
    provider = FavoriteProvider(fakeDb);
  });

  test('toggle menyimpan lalu menghapus', () async {
    await provider.toggle(artwork);
    expect(provider.isFavorite(1), isTrue);
    expect(fakeDb.saved.length, 1);

    await provider.toggle(artwork);
    expect(provider.isFavorite(1), isFalse);
    expect(fakeDb.saved, isEmpty);
  });

  test('remove menghapus karya', () async {
    await provider.toggle(artwork);
    await provider.remove(1);

    expect(provider.count, 0);
    expect(fakeDb.saved, isEmpty);
  });

  test('loadFavorites memuat data dari database', () async {
    fakeDb.saved.add(artwork);

    await provider.loadFavorites();

    expect(provider.count, 1);
    expect(provider.isFavorite(1), isTrue);
  });
}
