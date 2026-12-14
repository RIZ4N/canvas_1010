import 'package:material_ui/material_ui.dart';

import '../services/artwork_service.dart';

/// Gambar karya dari internet, lengkap dengan tampilan loading dan error.
/// Dipakai di kartu grid dan halaman detail.
class ArtworkImage extends StatelessWidget {
  final String url;
  final String label;
  final BoxFit fit;

  const ArtworkImage({
    super.key,
    required this.url,
    required this.label,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      headers: ArtworkService.headers,
      fit: fit,
      // Teks yang dibacakan screen reader (TalkBack) untuk gambar ini.
      semanticLabel: label,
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
    );
  }
}
