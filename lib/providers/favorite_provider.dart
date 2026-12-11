import 'package:flutter/foundation.dart';

import '../models/artwork.dart';
import '../services/database_service.dart';

/// Menyimpan koleksi karya favorit, disinkronkan dengan database sqflite.
/// Dipakai di halaman daftar (jumlah koleksi) dan halaman detail (tombol simpan).
class FavoriteProvider extends ChangeNotifier {
  final DatabaseService _db;

  FavoriteProvider(this._db);

  final List<Artwork> _items = [];

  /// Daftar favorit yang tidak bisa diubah dari luar provider.
  List<Artwork> get items => List.unmodifiable(_items);

  int get count => _items.length;

  bool isFavorite(int id) => _items.any((artwork) => artwork.id == id);

  /// Memuat koleksi dari database (dipanggil sekali saat app mulai).
  Future<void> loadFavorites() async {
    final favorites = await _db.getFavorites();
    _items
      ..clear()
      ..addAll(favorites);
    notifyListeners();
  }

  /// Tambah jika belum ada, hapus jika sudah ada.
  /// Database diubah dulu, baru list di memori, lalu beri tahu widget.
  Future<void> toggle(Artwork artwork) async {
    if (isFavorite(artwork.id)) {
      await _db.deleteFavorite(artwork.id);
      _items.removeWhere((item) => item.id == artwork.id);
    } else {
      await _db.insertFavorite(artwork);
      _items.add(artwork);
    }
    notifyListeners();
  }
}
