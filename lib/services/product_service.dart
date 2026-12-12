import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product.dart';

// Đọc dữ liệu sản phẩm từ tệp JSON được khai báo trong pubspec.yaml.
class ProductService {
  Future<List<Product>> loadProducts() async {
    final jsonText = await rootBundle.loadString('assets/data/products.json');
    final decoded = jsonDecode(jsonText) as List<dynamic>;

    return decoded
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
