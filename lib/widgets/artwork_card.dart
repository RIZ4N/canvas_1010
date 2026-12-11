import 'package:material_ui/material_ui.dart';

import '../models/artwork.dart';

/// Kartu satu karya di grid: gambar di atas, judul di bawah.
class ArtworkCard extends StatelessWidget {
  final Artwork artwork;

  const ArtworkCard({super.key, required this.artwork});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Image.network(
              artwork.imageUrl!,
              headers: const {'AIC-User-Agent': 'canvas_1010'},
              fit: BoxFit.cover,
              // Selama gambar diunduh, tampilkan indikator loading.
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return const Center(child: CircularProgressIndicator());
              },
              // Jika gambar gagal dimuat, tampilkan ikon gambar rusak.
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(Icons.broken_image, size: 48, color: Colors.grey),
                );
              },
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
    );
  }
}
