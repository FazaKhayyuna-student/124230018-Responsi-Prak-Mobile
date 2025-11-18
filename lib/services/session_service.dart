import 'dart:convert';
import 'package:my_anime_archive/models/product.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SessionService {
  final String _sessionKey = 'user_session'; // Untuk menyimpan username
  final String _favoritesKey =
      'user_favorites'; // Untuk menyimpan list anime favorit
  // --- TAMBAHKAN KEY BARU ---
  final String _profileImageKey =
      'user_profile_image'; // Untuk path foto profil

  // === Bagian Session Login ===

  // Simpan sesi login (username)
  Future<void> saveSession(String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionKey, username);
  }

  // Ambil sesi login (username)
  Future<String?> getSession() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_sessionKey);
  }

  // Hapus sesi login (logout)
  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
    // --- TAMBAHKAN INI SAAT LOGOUT ---
    await prefs.remove(_profileImageKey); // Hapus path foto juga
  }

  // --- FUNGSI BARU UNTUK FOTO PROFIL ---

  // Simpan path foto
  Future<void> saveProfileImagePath(String path) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileImageKey, path);
  }

  // Ambil path foto
  Future<String?> getProfileImagePath() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_profileImageKey);
  }

  // === Bagian Anime Favorit (INI KODE LAMA TAPI WAJIB ADA) ===

  // Ambil daftar favorit
  Future<List<Product>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    // Ambil list of string JSON
    final List<String> favoritesJson = prefs.getStringList(_favoritesKey) ?? [];

    // Ubah kembali dari string JSON ke objek Anime
    return favoritesJson.map((jsonString) {
      // Kita pakai json.decode di sini (dari 'dart:convert')
      return Product.fromJson(json.decode(jsonString));
    }).toList();
  }

  // Cek apakah anime sudah ada di favorit (untuk icon love)
  Future<bool> isFavorite(int productid) async {
    final favorites = await getFavorites();
    return favorites.any((product) => product.id == productid);
  }

  // Tambah/Hapus dari favorit (toggle)
  Future<bool> toggleFavorite(Product product) async {
    final prefs = await SharedPreferences.getInstance();
    List<Product> favorites = await getFavorites();
    bool isCurrentlyFavorite = false; // Status baru setelah di-toggle

    if (favorites.any((fav) => fav.id == product.id)) {
      // Jika sudah ada, hapus
      favorites.removeWhere((fav) => fav.id == product.id);
      isCurrentlyFavorite = false;
    } else {
      // Jika belum ada, tambahkan
      favorites.add(product);
      isCurrentlyFavorite = true;
    }

    // Ubah list objek Anime menjadi list string JSON
    List<String> favoritesJson = favorites.map((fav) {
      // Kita pakai json.encode di sini (dari 'dart:convert')
      return json
          .encode(fav.toJson()); // Gunakan method toJson() dari model Anime
    }).toList();

    // Simpan kembali ke Shared Preferences
    await prefs.setStringList(_favoritesKey, favoritesJson);
    return isCurrentlyFavorite; // Kembalikan status favorit yang baru
  }
}
