# Canvas 1010

Aplikasi galeri karya seni berbasis Flutter. Proyek akhir Aplikasi Mobile (DIF61144/DIF61145), Informatika Universitas Andalas.

- **Tema:** galeri seni. Pengguna menjelajah karya seni, melihat detailnya, dan menyimpan karya favorit ke koleksi pribadi.
- **applicationId:** `dev.appmob.rizan.canvas_1010`

## Sumber API

[Art Institute of Chicago API](https://api.artic.edu/docs/): publik, tanpa API key, JSON.

- Data: `https://api.artic.edu/api/v1/artworks` (daftar), `/artworks/search?q=` (pencarian), `/artworks/{id}` (detail)
- Gambar: `https://www.artic.edu/iiif/2/{image_id}/full/843,/0/default.jpg`

## Fitur

| Kode | Fitur | Lokasi |
|------|-------|--------|
| W1 | Halaman login, daftar karya, detail, Koleksi Saya, dan profil/pengaturan | `lib/pages/` |
| W2 | `GridView.builder`, `Image.network` dengan loading/error builder, logo lokal, font Lora | `lib/widgets/artwork_image.dart`, `assets/` |
| W3 | Provider: `FavoriteProvider` (koleksi favorit) dipakai di beberapa halaman | `lib/providers/` |
| W4 | REST API dengan model `fromJson`, cek `statusCode`, `timeout`, serta keadaan loading, data, kosong, dan error disertai tombol coba lagi | `lib/services/artwork_service.dart` |
| W5 | `shared_preferences` untuk mode gelap; `sqflite` untuk koleksi favorit (tambah, tampil, hapus) | `lib/services/database_service.dart` |
| W6 | Hero dari grid ke detail, animasi `TweenAnimationBuilder`, geser untuk menghapus (Dismissible), tarik untuk memuat ulang (RefreshIndicator) | `lib/pages/` |
| W7 | Firebase Auth (registrasi, login, logout) dengan pesan error Bahasa Indonesia; auth gate memakai `authStateChanges` | `lib/services/auth_service.dart`, `lib/pages/auth_gate.dart` |
| W8 | Unit test dan widget test memakai fake, tanpa jaringan asli | `test/` |
| W9 | APK rilis ditandatangani keystore sendiri, dengan ikon kustom | `android/` |
| Bonus | Pencarian karya dengan debounce | `lib/pages/artwork_list_page.dart` |

## Struktur folder

```
lib/
  main.dart     MultiProvider dan tema
  models/       kelas data dan fromJson
  services/     HTTP, Firebase Auth, database
  providers/    ChangeNotifier
  pages/        satu file per halaman
  widgets/      widget yang dipakai ulang
test/           unit test dan widget test
```

## Cara menjalankan

Kebutuhan: Flutter SDK (Dart ^3.14) dan perangkat Android atau emulator dengan koneksi internet.

```bash
flutter pub get
flutter run            # mode debug
flutter analyze        # analisis statis
flutter test           # menjalankan test
flutter build apk --release   # APK rilis (butuh android/key.properties dan keystore sendiri)
```

Konfigurasi Firebase (`android/app/google-services.json`, `lib/firebase_options.dart`) sudah ada di repo. Keystore dan `key.properties` sengaja tidak di-commit.
