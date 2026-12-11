import 'package:material_ui/material_ui.dart';

import '../models/artwork.dart';
import '../widgets/artwork_image.dart';

/// Halaman detail satu karya. Data diterima lewat constructor.
class ArtworkDetailPage extends StatelessWidget {
  final Artwork artwork;

  const ArtworkDetailPage({super.key, required this.artwork});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(artwork.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Tag sama dengan di ArtworkCard, sehingga gambar "terbang"
          // dari grid ke halaman ini.
          Hero(
            tag: 'artwork-${artwork.id}',
            child: ArtworkImage(url: artwork.imageUrl!, fit: BoxFit.contain),
          ),
          const SizedBox(height: 16),
          Text(
            artwork.title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(artwork.artist, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 4),
          Text(artwork.date, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
