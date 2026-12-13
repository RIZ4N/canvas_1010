import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/settings_provider.dart';

/// Halaman profil dan pengaturan aplikasi.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // watch: halaman dibangun ulang saat pengaturan berubah.
    final isDarkMode = context.watch<SettingsProvider>().isDarkMode;

    return Scaffold(
      appBar: AppBar(title: const Text('Profil & Pengaturan')),
      body: ListView(
        children: [
          const SizedBox(height: 24),
          Image.asset('assets/images/logo.png', height: 80),
          const SizedBox(height: 8),
          const Text(
            'Canvas 1010',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          // Email pengguna dan tombol logout ditambahkan saat tahap Firebase.
          const SizedBox(height: 24),
          const Divider(),
          SwitchListTile(
            title: const Text('Mode gelap'),
            secondary: const Icon(Icons.dark_mode),
            value: isDarkMode,
            // read: hanya menjalankan aksi, tidak perlu mendengarkan perubahan.
            onChanged: (value) {
              context.read<SettingsProvider>().setDarkMode(value);
            },
          ),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Sumber data'),
            subtitle: Text('Art Institute of Chicago API'),
          ),
        ],
      ),
    );
  }
}
