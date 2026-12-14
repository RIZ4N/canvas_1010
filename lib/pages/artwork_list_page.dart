import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/artwork.dart';
import '../providers/favorite_provider.dart';
import '../services/artwork_service.dart';
import '../widgets/artwork_card.dart';
import 'collection_page.dart';
import 'profile_page.dart';

/// Halaman daftar karya seni dalam bentuk grid.
class ArtworkListPage extends StatefulWidget {
  /// Opsional: diisi service palsu saat pengujian.
  final ArtworkService? service;

  const ArtworkListPage({super.key, this.service});

  @override
  State<ArtworkListPage> createState() => _ArtworkListPageState();
}

class _ArtworkListPageState extends State<ArtworkListPage> {
  late final ArtworkService _service;
  late Future<List<Artwork>> _futureArtworks;
  final _searchController = TextEditingController();
  String _query = '';
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? ArtworkService();
    _futureArtworks = _service.fetchArtworks();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  /// Debounce: request baru dikirim 500 ms setelah pengguna berhenti
  /// mengetik, supaya tidak memanggil API di setiap huruf.
  void _onSearchChanged(String value) {
    setState(() => _query = value.trim()); // juga untuk tombol clear
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), _loadArtworks);
  }

  /// Dipanggil tombol "Coba lagi": buat Future baru agar FutureBuilder
  /// mengulang dari keadaan loading.
  void _loadArtworks() {
    setState(() {
      _futureArtworks = _service.fetchArtworks(query: _query);
    });
  }

  /// Dipanggil pull-to-refresh: pasang Future baru, lalu tunggu sampai
  /// selesai agar indikator refresh berhenti berputar.
  Future<void> _refresh() async {
    final future = _service.fetchArtworks(query: _query);
    setState(() {
      _futureArtworks = future;
    });
    try {
      await future;
    } catch (_) {
      // Error sudah ditampilkan oleh FutureBuilder.
    }
  }

  @override
  Widget build(BuildContext context) {
    final favoriteCount = context.watch<FavoriteProvider>().count;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/images/logo.png', height: 32),
            const SizedBox(width: 8),
            const Text('Canvas'),
          ],
        ),
        actions: [
          // Badge menampilkan jumlah koleksi; label disembunyikan jika 0.
          // Ketuk untuk membuka halaman Koleksi Saya.
          IconButton(
            tooltip: 'Koleksi Saya',
            icon: Badge(
              label: Text('$favoriteCount'),
              isLabelVisible: favoriteCount > 0,
              child: const Icon(Icons.collections_bookmark),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CollectionPage()),
              );
            },
          ),
          IconButton(
            tooltip: 'Profil',
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Cari karya...',
                border: const OutlineInputBorder(),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Hapus pencarian',
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                      ),
              ),
            ),
          ),
          Expanded(child: _buildArtworks()),
        ],
      ),
    );
  }

  /// Grid karya beserta 4 keadaan data (loading, error, kosong, data).
  Widget _buildArtworks() {
    return FutureBuilder<List<Artwork>>(
      future: _futureArtworks,
      builder: (context, snapshot) {
        // 1. Loading (hanya jika belum ada data; saat refresh grid lama
        //    tetap tampil karena FutureBuilder menyimpan data sebelumnya)
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        // 2. Error
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.wifi_off, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text(
                    'Gagal memuat karya. Periksa koneksi internet Anda.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadArtworks,
                    child: const Text('Coba lagi'),
                  ),
                ],
              ),
            ),
          );
        }

        // 3. Kosong
        final artworks = snapshot.data ?? [];
        if (artworks.isEmpty) {
          return Center(
            child: Text(
              _query.isEmpty
                  ? 'Belum ada karya untuk ditampilkan.'
                  : 'Tidak ada karya yang cocok dengan "$_query".',
              textAlign: TextAlign.center,
            ),
          );
        }

        // 4. Data — tarik ke bawah untuk memuat ulang (gesture W6).
        // Saat memuat ulang, grid lama tetap tampil dengan garis progres tipis.
        final reloading = snapshot.connectionState == ConnectionState.waiting;
        return Column(
          children: [
            if (reloading) const LinearProgressIndicator(minHeight: 2),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _refresh,
                child: GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: artworks.length,
                  itemBuilder: (context, index) {
                    return ArtworkCard(artwork: artworks[index]);
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
