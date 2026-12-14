import 'package:material_ui/material_ui.dart';

import '../models/artwork.dart';
import '../pages/artwork_detail_page.dart';
import 'artwork_image.dart';

/// Kartu satu karya di grid: gambar di atas, judul di bawah.
/// Ketuk kartu untuk membuka halaman detail.
class ArtworkCard extends StatelessWidget {
  final Artwork artwork;

  const ArtworkCard({super.key, required this.artwork});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      // InkWell di dalam Card agar efek riak (ripple) terlihat di atas kartu.
      child: InkWell(
        onTap: () {
          // Kirim data karya ke halaman detail lewat constructor.
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ArtworkDetailPage(artwork: artwork),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              // Tag Hero harus sama dengan di halaman detail.
              child: Hero(
                tag: 'artwork-${artwork.id}',
                child: ArtworkImage(url: artwork.imageUrl!, label: artwork.title),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                artwork.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
