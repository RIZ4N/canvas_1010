import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../services/auth_service.dart';
import 'artwork_list_page.dart';
import 'login_page.dart';

/// Penjaga halaman: memilih halaman sesuai status login dari Firebase.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    // read: AuthService tidak pernah berubah, perubahan login datang dari stream.
    final authService = context.read<AuthService>();

    return StreamBuilder<User?>(
      stream: authService.authStateChanges,
      builder: (context, snapshot) {
        // Status login belum diketahui: tampilkan spinner.
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        // Sudah login: masuk ke halaman utama.
        if (snapshot.data != null) {
          return const ArtworkListPage();
        }
        // Belum login: tampilkan halaman login.
        return const LoginPage();
      },
    );
  }
}
