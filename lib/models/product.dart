// Mô tả cấu trúc của một sản phẩm và chuyển dữ liệu JSON thành đối tượng Dart.
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.price,
    required this.oldPrice,
    required this.rating,
    required this.reviewCount,
    required this.description,
    required this.sizes,
    required this.imageUrl,
    required this.tag,
  });

  final String id;
  final String name;
  final String brand;
  final String category;
  final int price;
  final int? oldPrice;
  final double rating;
  final int reviewCount;
  final String description;
  final List<int> sizes;
  final String imageUrl;
  final String? tag;

  // Đọc từng trường từ JSON; oldPrice và tag được phép không có giá trị.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      brand: json['brand'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toInt(),
      oldPrice: (json['oldPrice'] as num?)?.toInt(),
      rating: (json['rating'] as num).toDouble(),
      reviewCount: (json['reviewCount'] as num).toInt(),
      description: json['description'] as String,
      sizes: (json['sizes'] as List<dynamic>)
          .map((size) => (size as num).toInt())
          .toList(),
      imageUrl: json['imageUrl'] as String,
      tag: json['tag'] as String?,
    );
  }
}
