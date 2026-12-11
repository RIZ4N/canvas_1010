import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'pages/artwork_list_page.dart';
import 'providers/favorite_provider.dart';
import 'services/database_service.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        // Provider dibuat lalu langsung memuat koleksi dari database.
        ChangeNotifierProvider(
          create: (_) => FavoriteProvider(DatabaseService())..loadFavorites(),
        ),
      ],
      child: const CanvasApp(),
    ),
  );
}

/// Widget root aplikasi Canvas 1010.
class CanvasApp extends StatelessWidget {
  const CanvasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Canvas 1010',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8B5E3C)),
        fontFamily: 'Lora',
      ),
      // Sementara langsung ke daftar karya; nanti diganti alur login.
      home: const ArtworkListPage(),
    );
  }
}
