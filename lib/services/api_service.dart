import 'package:dio/dio.dart';
import 'package:my_anime_archive/models/product.dart'; // Import model Anime kita

class ApiService {
  // 1. Buat satu 'instance' Dio untuk digunakan di kelas ini
  final Dio _dio = Dio();

  // 2. Tentukan URL dasar dari API Jikan
  final String _baseUrl = 'https://fakestoreapi.com';

  // 3. Buat fungsi untuk mengambil daftar Top Anime
  //    Fungsi ini akan mengembalikan 'List<Anime>' di masa depan (Future)
  Future<List<Product>> getProducts() async {
    try {
      // 4. Panggil endpoint '/top/anime'
      final response = await _dio.get('$_baseUrl/products');

      // 5. Cek apakah panggilan API berhasil (Status Code 200 = OK)
      if (response.statusCode == 200) {
        // 6. Fake Store API mengembalikan list produk langsung (bukan dalam kunci 'data')
        //    Kita ambil list tersebut
        final List<dynamic> data = response.data as List<dynamic>;

        // 7. Ubah setiap item di list JSON mentah menjadi objek Product
        //    (Menggunakan 'Product.fromJson' yang sudah kita buat di model)
        return data
            .map((json) => Product.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        // Jika status code bukan 200, lempar error
        throw Exception(
            'Failed to load products (Status code: ${response.statusCode})');
      }
    } catch (e) {
      // 8. Tangani error (misal tidak ada koneksi internet)
      print('❌ API Error in getProducts: $e');
      throw Exception('Failed to load products: $e');
    }
  }

  // Bonus: Fungsi untuk mengambil produk berdasarkan kategori
  Future<List<Product>> getProductsByCategory(String category) async {
    try {
      final response = await _dio.get('$_baseUrl/products/category/$category');

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data as List<dynamic>;
        return data
            .map((json) => Product.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(
            'Failed to load products by category (Status code: ${response.statusCode})');
      }
    } catch (e) {
      print(e);
      throw Exception('Failed to load products by category: $e');
    }
  }

  // Bonus: Fungsi untuk mengambil kategori yang tersedia
  Future<List<String>> getCategories() async {
    try {
      final response = await _dio.get('$_baseUrl/products/categories');

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data as List<dynamic>;
        return data.cast<String>();
      } else {
        throw Exception(
            'Failed to load categories (Status code: ${response.statusCode})');
      }
    } catch (e) {
      print(e);
      throw Exception('Failed to load categories: $e');
    }
  }
}
