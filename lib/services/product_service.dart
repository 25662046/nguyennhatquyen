import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product.dart';

class ProductService {
  Future<List<Product>> loadProducts() async {
    final jsonText = await rootBundle.loadString('assets/products.json');
    final decoded = jsonDecode(jsonText) as List<dynamic>;

    return decoded
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
