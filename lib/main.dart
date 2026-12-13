import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'pages/artwork_list_page.dart';
import 'providers/favorite_provider.dart';
import 'providers/settings_provider.dart';
import 'services/database_service.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        // Provider dibuat lalu langsung memuat koleksi dari database.
        ChangeNotifierProvider(
          create: (_) => FavoriteProvider(DatabaseService())..loadFavorites(),
        ),
        // Provider pengaturan langsung membaca mode gelap tersimpan.
        ChangeNotifierProvider(
          create: (_) => SettingsProvider()..loadSettings(),
        ),
      ],
      child: const CanvasApp(),
    ),
  );
}

/// Widget root aplikasi Canvas 1010.
class CanvasApp extends StatelessWidget {
  const CanvasApp({super.key});

  static const _seedColor = Color(0xFF8B5E3C);

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.watch<SettingsProvider>().isDarkMode;

    return MaterialApp(
      title: 'Canvas 1010',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _seedColor),
        fontFamily: 'Lora',
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.dark,
        ),
        fontFamily: 'Lora',
      ),
      // Tema dipilih dari pengaturan yang tersimpan.
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      // Sementara langsung ke daftar karya; nanti diganti alur login.
      home: const ArtworkListPage(),
    );
  }
}
