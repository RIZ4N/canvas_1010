import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Menyimpan pengaturan aplikasi (mode gelap) di SharedPreferences.
/// Dipakai di main.dart (tema) dan halaman profil (switch).
class SettingsProvider extends ChangeNotifier {
  static const _darkModeKey = 'dark_mode';

  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  /// Membaca pengaturan tersimpan (dipanggil sekali saat app mulai).
  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool(_darkModeKey) ?? false;
    notifyListeners();
  }

  /// Mengubah mode gelap, menyimpannya, lalu memberi tahu UI.
  Future<void> setDarkMode(bool value) async {
    _isDarkMode = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, value);
    notifyListeners();
  }
}
