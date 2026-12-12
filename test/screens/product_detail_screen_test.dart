import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shop_app/models/product.dart';
import 'package:shop_app/screens/product_detail_screen.dart';

void main() {
  testWidgets('Desktop product details use a compact side-by-side layout',
      (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const product = Product(
      id: 1,
      name: 'Tai nghe không dây',
      price: 890000,
      description: 'Tai nghe có chống ồn và pin sử dụng lâu.',
      imageUrl: 'assets/images/headphones.jpg',
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: ProductDetailScreen(product: product),
      ),
    );
    await tester.pump();

    expect(find.byKey(const Key('desktopProductLayout')), findsOneWidget);
    final imageSize =
        tester.getSize(find.byKey(const Key('productDetailImage')));
    expect(imageSize.width, lessThanOrEqualTo(340));
    expect(imageSize.height, lessThanOrEqualTo(280));
  });
}
