# Flutter Shop App

Ứng dụng Flutter hiển thị danh sách sản phẩm lấy từ file JSON local,
rồi điều hướng sang trang chi tiết bằng `Navigator`.

## Yêu cầu môi trường

- Windows, macOS hoặc Linux
- Flutter SDK stable
- Dart đi kèm Flutter
- Android Studio hoặc VS Code
- Emulator Android hoặc thiết bị thật

## Tạo project và chạy

```bash
flutter create shop_app
cd shop_app
flutter pub get
flutter run
```

Với project này, mở thư mục project trong VS Code và chạy:

```bash
flutter pub get
flutter run
```

## Cấu trúc code

- `lib/main.dart`: điểm bắt đầu, cấu hình `MaterialApp` và theme.
- `lib/models/product.dart`: model dữ liệu `Product`, chuyển JSON sang Dart object.
- `lib/services/product_service.dart`: đọc và giải mã `assets/products.json`.
- `lib/screens/product_list_screen.dart`: tải dữ liệu và hiển thị danh sách dạng lưới.
- `lib/screens/product_detail_screen.dart`: trang chi tiết của một sản phẩm.
- `lib/widgets/product_card.dart`: widget thẻ sản phẩm dùng lại.
- `assets/products.json`: dữ liệu sản phẩm JSON.
- `pubspec.yaml`: tên project, thư viện và khai báo assets.

## Giải thích luồng chạy

1. `main.dart` gọi `runApp()` để khởi chạy ứng dụng.
2. `ShopApp` tạo `MaterialApp` và đặt `ProductListScreen` làm màn hình đầu tiên.
3. `ProductListScreen` gọi `ProductService.loadProducts()` để đọc file JSON.
4. `jsonDecode()` chuyển chuỗi JSON thành dữ liệu Dart; `Product.fromJson()` chuyển từng phần tử thành object `Product`.
5. `FutureBuilder` xử lý ba trạng thái: đang tải, có lỗi và tải thành công.
6. Mỗi `ProductCard` nhận một object `Product` và hàm `onTap`.
7. Khi bấm thẻ, `Navigator.push()` mở `ProductDetailScreen` với đúng object sản phẩm đã chọn.
8. AppBar ở trang chi tiết tự có nút quay lại để `Navigator` đóng màn hình hiện tại.

## Cách đổi sang API

Dùng package `http` trong `pubspec.yaml`, thêm:

```yaml
dependencies:
  http: ^1.2.2
```

Sau đó thay hàm `loadProducts()` trong `lib/services/product_service.dart` bằng:

```dart
Future<List<Product>> loadProducts() async {
  final uri = Uri.parse('https://example.com/api/products');
  final response = await http.get(uri);

  if (response.statusCode != 200) {
    throw Exception('Lỗi tải dữ liệu: ${response.statusCode}');
  }

  final decoded = jsonDecode(response.body) as List<dynamic>;
  return decoded
      .map((item) => Product.fromJson(item as Map<String, dynamic>))
      .toList();
}
```

API này cần trả về mảng JSON có các trường `id`, `name`, `price`, `description` và `imageUrl`.