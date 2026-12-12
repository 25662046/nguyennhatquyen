import 'package:flutter_test/flutter_test.dart';
import 'package:shop_app/models/product.dart';

void main() {
  test('Product.fromJson creates a product from JSON', () {
    final product = Product.fromJson({
      'id': 1,
      'name': 'Tai nghe',
      'price': 890000,
      'description': 'Mô tả',
      'imageUrl': 'https://example.com/image.jpg',
    });

    expect(product.id, 1);
    expect(product.name, 'Tai nghe');
    expect(product.price, 890000);
  });
}
