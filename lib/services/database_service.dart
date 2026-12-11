import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/artwork.dart';

/// Menyimpan koleksi favorit di database lokal SQLite (canvas.db).
/// Method-nya instance (bukan static) supaya bisa diganti versi palsu saat test.
class DatabaseService {
  Database? _db;

  /// Membuka database sekali, lalu memakai koneksi yang sama berikutnya.
  Future<Database> get _database async {
    _db ??= await openDatabase(
      join(await getDatabasesPath(), 'canvas.db'),
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE favorites ('
          'id INTEGER PRIMARY KEY, '
          'title TEXT, '
          'artist_display TEXT, '
          'date_display TEXT, '
          'image_id TEXT)',
        );
      },
    );
    return _db!;
  }

  /// Ambil semua karya favorit dari tabel.
  Future<List<Artwork>> getFavorites() async {
    final db = await _database;
    final rows = await db.query('favorites');
    return rows.map((row) => Artwork.fromJson(row)).toList();
  }

  /// Simpan karya; jika id sudah ada, datanya ditimpa.
  Future<void> insertFavorite(Artwork artwork) async {
    final db = await _database;
    await db.insert(
      'favorites',
      artwork.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Hapus karya berdasarkan id.
  Future<void> deleteFavorite(int id) async {
    final db = await _database;
    await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }
}
