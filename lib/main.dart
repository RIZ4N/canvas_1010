import 'package:material_ui/material_ui.dart';

import 'pages/artwork_list_page.dart';

void main() {
  runApp(const CanvasApp());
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
