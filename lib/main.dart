import 'package:material_ui/material_ui.dart';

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
      ),
      home: const Scaffold(
        body: Center(
          child: Text('Canvas 1010'),
        ),
      ),
    );
  }
}
