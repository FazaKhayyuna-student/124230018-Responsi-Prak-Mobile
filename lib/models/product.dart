class Product {
  // 1. Definisikan data yang ingin kita ambil dari Fake Store API
  final int id; // ID unik dari produk
  final String title;
  final double price;
  final String description;
  final String image; // URL untuk gambar produk
  final String category;
  final double rating; // Rating dari produk

  // 2. Constructor standar
  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.category,
    required this.rating,
  });

  // 3. 'Constructor' khusus: untuk membuat objek Product dari data JSON API
  factory Product.fromJson(Map<String, dynamic> json) {
    // Handle rating object yang bisa null
    double ratingValue = 0.0;
    if (json['rating'] != null) {
      if (json['rating'] is Map) {
        // Rating is an object like {"rate": 4.5, "count": 120}
        ratingValue =
            ((json['rating'] as Map)['rate'] as num? ?? 0.0).toDouble();
      } else if (json['rating'] is num) {
        // Rating is already a number
        ratingValue = (json['rating'] as num).toDouble();
      }
    }

    return Product(
      id: json['id'] as int,
      title: json['title'] as String? ?? 'No Title',
      price: (json['price'] as num? ?? 0.0).toDouble(),
      description:
          json['description'] as String? ?? 'No description available.',
      image: json['image'] as String? ??
          'https://placehold.co/500x500/DDDDDD/000000?text=No+Image',
      category: json['category'] as String? ?? 'Unknown',
      rating: ratingValue,
    );
  }

  // 4. Convert objek Product kembali ke JSON (opsional, untuk POST/PUT)
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'price': price,
        'description': description,
        'image': image,
        'category': category,
        'rating': rating,
      };
}
