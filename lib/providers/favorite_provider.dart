import 'package:flutter/foundation.dart';

import '../models/artwork.dart';

/// Menyimpan koleksi karya favorit (sementara di memori).
/// Dipakai di halaman daftar (jumlah koleksi) dan halaman detail (tombol simpan).
class FavoriteProvider extends ChangeNotifier {
  final List<Artwork> _items = [];

  /// Daftar favorit yang tidak bisa diubah dari luar provider.
  List<Artwork> get items => List.unmodifiable(_items);

  int get count => _items.length;

  bool isFavorite(int id) => _items.any((artwork) => artwork.id == id);

  /// Tambah jika belum ada, hapus jika sudah ada, lalu beri tahu widget.
  void toggle(Artwork artwork) {
    if (isFavorite(artwork.id)) {
      _items.removeWhere((item) => item.id == artwork.id);
    } else {
      _items.add(artwork);
    }
    notifyListeners();
  }
}
