/// Data satu karya seni dari Art Institute of Chicago API.
class Artwork {
  final int id;
  final String title;
  final String artist;
  final String date;
  final String? imageId; // bisa null: tidak semua karya punya gambar

  const Artwork({
    required this.id,
    required this.title,
    required this.artist,
    required this.date,
    this.imageId,
  });

  /// Membuat Artwork dari satu objek JSON di dalam `data` API.
  /// Field yang null diganti nilai default agar UI tidak error.
  factory Artwork.fromJson(Map<String, dynamic> json) {
    return Artwork(
      id: json['id'] as int,
      title: json['title'] as String? ?? 'Tanpa judul',
      artist: json['artist_display'] as String? ?? 'Seniman tidak diketahui',
      date: json['date_display'] as String? ?? '-',
      imageId: json['image_id'] as String?,
    );
  }

  /// Mengubah Artwork menjadi Map untuk disimpan di database.
  /// Key sama dengan JSON API, jadi bisa dibaca ulang dengan Artwork.fromJson.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'artist_display': artist,
      'date_display': date,
      'image_id': imageId,
    };
  }

  /// URL gambar format IIIF, atau null jika karya tidak punya gambar.
  String? get imageUrl {
    if (imageId == null) return null;
    return 'https://www.artic.edu/iiif/2/$imageId/full/843,/0/default.jpg';
  }
}
