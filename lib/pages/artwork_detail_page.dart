import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/artwork.dart';
import '../providers/favorite_provider.dart';
import '../widgets/artwork_image.dart';

/// Halaman detail satu karya. Data diterima lewat constructor.
class ArtworkDetailPage extends StatelessWidget {
  final Artwork artwork;

  const ArtworkDetailPage({super.key, required this.artwork});

  @override
  Widget build(BuildContext context) {
    // watch: halaman dibangun ulang saat koleksi berubah.
    final isFavorite = context.watch<FavoriteProvider>().isFavorite(artwork.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(artwork.title),
        actions: [
          IconButton(
            icon: Icon(isFavorite ? Icons.bookmark : Icons.bookmark_border),
            tooltip: isFavorite ? 'Hapus dari koleksi' : 'Simpan ke koleksi',
            // read: hanya memanggil aksi, tidak perlu mendengarkan perubahan.
            onPressed: () => context.read<FavoriteProvider>().toggle(artwork),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Tag sama dengan di ArtworkCard, sehingga gambar "terbang"
          // dari grid ke halaman ini.
          Hero(
            tag: 'artwork-${artwork.id}',
            child: ArtworkImage(
              url: artwork.imageUrl!,
              label: artwork.title,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 16),
          // Animasi implicit: value berjalan 0 → 1 sekali saat halaman dibuka.
          // Info memudar masuk (Opacity) sambil bergeser naik dari 20 px.
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, 20 * (1 - value)),
                  child: child,
                ),
              );
            },
            // child dibuat sekali saja, tidak ikut dibangun ulang tiap frame.
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  artwork.title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(artwork.artist, style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 4),
                Text(artwork.date, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
