import 'package:flutter_test/flutter_test.dart';

import 'package:canvas_1010/models/artwork.dart';

void main() {
  test('fromJson membaca semua field', () {
    final artwork = Artwork.fromJson({
      'id': 7,
      'title': 'Malam Berbintang',
      'artist_display': 'Pelukis A\nBelanda',
      'date_display': '1889',
      'image_id': 'img7',
    });

    expect(artwork.id, 7);
    expect(artwork.title, 'Malam Berbintang');
    expect(artwork.artist, 'Pelukis A\nBelanda');
    expect(artwork.date, '1889');
    expect(artwork.imageId, 'img7');
    expect(
      artwork.imageUrl,
      'https://www.artic.edu/iiif/2/img7/full/843,/0/default.jpg',
    );
  });

  test('fromJson memakai nilai default saat field null', () {
    final artwork = Artwork.fromJson({
      'id': 1,
      'title': null,
      'artist_display': null,
      'date_display': null,
      'image_id': null,
    });

    expect(artwork.title, 'Tanpa judul');
    expect(artwork.artist, 'Seniman tidak diketahui');
    expect(artwork.date, '-');
    expect(artwork.imageId, isNull);
  });

  test('imageUrl null jika imageId null', () {
    const artwork = Artwork(id: 1, title: 'A', artist: 'B', date: 'C');
    expect(artwork.imageUrl, isNull);
  });

  test('toMap lalu fromJson menghasilkan data yang sama', () {
    const asli = Artwork(
      id: 3,
      title: 'Judul',
      artist: 'Seniman',
      date: '1900',
      imageId: 'img3',
    );

    final salinan = Artwork.fromJson(asli.toMap());

    expect(salinan.id, asli.id);
    expect(salinan.title, asli.title);
    expect(salinan.artist, asli.artist);
    expect(salinan.date, asli.date);
    expect(salinan.imageId, asli.imageId);
  });
}
