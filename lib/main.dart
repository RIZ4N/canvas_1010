import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'pages/auth_gate.dart';
import 'providers/favorite_provider.dart';
import 'providers/settings_provider.dart';
import 'services/auth_service.dart';
import 'services/database_service.dart';

Future<void> main() async {
  // Siapkan binding Flutter agar plugin (Firebase) bisa dipakai sebelum runApp.
  WidgetsFlutterBinding.ensureInitialized();
  // Hubungkan app ke project Firebase sesuai platform (Android/iOS/web).
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Baca mode gelap SEBELUM runApp, supaya frame pertama sudah memakai
  // tema yang benar (tidak berkedip terang dulu).
  final settings = SettingsProvider();
  await settings.loadSettings();

  runApp(
    MultiProvider(
      providers: [
        // AuthService biasa (bukan ChangeNotifier): cukup Provider.
        Provider<AuthService>(create: (_) => AuthService()),
        // Provider dibuat lalu langsung memuat koleksi dari database.
        ChangeNotifierProvider(
          create: (_) => FavoriteProvider(DatabaseService())..loadFavorites(),
        ),
        // .value: provider memakai objek settings yang sudah dimuat di atas.
        ChangeNotifierProvider.value(value: settings),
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
      // AuthGate memilih halaman login atau daftar karya sesuai status login.
      home: const AuthGate(),
    );
  }
}
