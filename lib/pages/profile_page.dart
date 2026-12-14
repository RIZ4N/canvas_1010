import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/settings_provider.dart';
import '../services/auth_service.dart';

/// Halaman profil dan pengaturan aplikasi.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // watch: halaman dibangun ulang saat pengaturan berubah.
    final isDarkMode = context.watch<SettingsProvider>().isDarkMode;
    final email = context.watch<AuthService>().currentUser?.email ?? '-';

    final errorColor = Theme.of(context).colorScheme.error;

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
          const SizedBox(height: 4),
          Text(email, textAlign: TextAlign.center),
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
          ListTile(
            leading: Icon(Icons.logout, color: errorColor),
            title: Text('Keluar', style: TextStyle(color: errorColor)),
            onTap: () {
              // Ambil service sebelum halaman ditutup, karena context ikut hilang.
              final authService = context.read<AuthService>();
              Navigator.popUntil(context, (route) => route.isFirst);
              // AuthGate mendengar authStateChanges lalu menampilkan LoginPage.
              authService.signOut();
            },
          ),
        ],
      ),
    );
  }
}
