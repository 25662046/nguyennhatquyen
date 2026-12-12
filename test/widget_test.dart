import 'package:flutter_test/flutter_test.dart';
import 'package:shop_app/main.dart';
import 'package:shop_app/screens/product_list_screen.dart';

void main() {
  testWidgets('App shows the store screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ShopApp());

    expect(find.text('Cửa hàng'), findsOneWidget);
    expect(find.byType(ProductListScreen), findsOneWidget);
  });
}
