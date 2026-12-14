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

  /// Hapus satu karya dari koleksi.
  /// List di memori dihapus dan widget diberi tahu DULU, baru database.
  /// Urutan ini penting untuk Dismissible: setelah digeser, item harus
  /// langsung hilang dari tree, tidak boleh menunggu database selesai.
  Future<void> remove(int id) async {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
    await _db.deleteFavorite(id);
  }

  /// Tambah jika belum ada, hapus jika sudah ada.
  /// Sama seperti remove: list di memori diubah DULU, baru database.
  /// Jadi jika tombol diketuk dua kali cepat, ketukan kedua sudah melihat
  /// karya ini sebagai favorit dan tidak menambahkannya dua kali.
  Future<void> toggle(Artwork artwork) async {
    if (isFavorite(artwork.id)) {
      await remove(artwork.id);
    } else {
      _items.add(artwork);
      notifyListeners();
      await _db.insertFavorite(artwork);
    }
  }
}
