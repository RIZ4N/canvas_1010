import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/favorite_provider.dart';
import '../widgets/artwork_image.dart';
import 'artwork_detail_page.dart';

/// Halaman "Koleksi Saya": daftar karya favorit yang tersimpan di database.
/// Geser item ke kiri untuk menghapusnya dari koleksi.
class CollectionPage extends StatelessWidget {
  const CollectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    // watch: halaman dibangun ulang saat koleksi berubah.
    final items = context.watch<FavoriteProvider>().items;

    return Scaffold(
      appBar: AppBar(title: const Text('Koleksi Saya')),
      body: items.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.collections_bookmark,
                        size: 64, color: Colors.grey),
                    SizedBox(height: 16),
                    Text(
                      'Koleksi masih kosong. Simpan karya dari halaman detail.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final artwork = items[index];

                // Dismissible: gesture geser untuk menghapus.
                // Key harus unik per item agar Flutter tahu item mana yang hilang.
                return Dismissible(
                  key: ValueKey(artwork.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (direction) {
                    // read: hanya memanggil aksi.
                    context.read<FavoriteProvider>().remove(artwork.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Dihapus dari koleksi')),
                    );
                  },
                  child: ListTile(
                    leading: SizedBox(
                      width: 56,
                      height: 56,
                      child: ArtworkImage(url: artwork.imageUrl!, label: artwork.title),
                    ),
                    title: Text(artwork.title),
                    subtitle: Text(
                      artwork.artist,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ArtworkDetailPage(artwork: artwork),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
