# Sân Cỏ Store - ứng dụng bán giày đá bóng

Ứng dụng Flutter mẫu dành cho người mới học Dart. Danh sách sản phẩm được đọc
từ tệp JSON trong ứng dụng; chạm vào một sản phẩm để mở trang chi tiết tương ứng.
Ảnh sản phẩm dùng URL ảnh trực tuyến, vì vậy thiết bị cần kết nối Internet để
tải ảnh. Nếu ảnh không tải được, ứng dụng hiện biểu tượng bóng đá thay thế.

## Tạo project và chạy

1. Cài Flutter SDK và Android Studio (hoặc Xcode nếu chạy trên iOS), rồi kiểm tra:

   ```bash
   flutter doctor
   ```

2. Tạo project Flutter mới:

   ```bash
   flutter create san_giay_da_banh
   cd san_giay_da_banh
   ```

3. Chép các thư mục `lib/`, `assets/` và tệp `pubspec.yaml` trong bài này vào
   thư mục project vừa tạo, thay thế tệp trùng tên.

4. Tải cấu hình gói và khởi chạy ứng dụng:

   ```bash
   flutter pub get
   flutter run
   ```

Không cần cài thêm thư viện bên ngoài. Nếu đổi tên asset JSON, cập nhật đường
dẫn tương ứng trong `pubspec.yaml` và `ProductService`.

## Cấu trúc và chức năng từng tệp

- `pubspec.yaml`: khai báo thông tin project Flutter và đăng ký JSON làm asset.
- `assets/data/products.json`: dữ liệu mẫu gồm tên, giá, mô tả, kích cỡ, đánh giá
  và URL ảnh của từng đôi giày. Có thể sửa hoặc thêm sản phẩm theo cùng cấu trúc.
- `lib/main.dart`: điểm bắt đầu ứng dụng, cấu hình giao diện chung và màn hình đầu.
- `lib/models/product.dart`: lớp `Product` biểu diễn sản phẩm; `fromJson` chuyển
  từng đối tượng JSON thành dữ liệu Dart có kiểu.
- `lib/services/product_service.dart`: đọc JSON bằng `rootBundle`, giải mã bằng
  `jsonDecode` và tạo danh sách `Product`.
- `lib/screens/product_list_screen.dart`: tải và hiển thị sản phẩm; xử lý tìm
  kiếm, lọc thương hiệu, trạng thái đang tải/lỗi và điều hướng bằng `Navigator`.
- `lib/widgets/product_card.dart`: thẻ sản phẩm dùng lại trong lưới; hiển thị
  ảnh, nhãn, tên, đánh giá và giá.
- `lib/screens/product_detail_screen.dart`: nhận đúng sản phẩm đã nhấn, hiển thị
  thông tin chi tiết, cho chọn size và minh họa thao tác thêm vào giỏ hàng.

## Thay ảnh sản phẩm

Mỗi sản phẩm trong JSON có trường `imageUrl`. Thay URL này bằng ảnh của bạn đã
được tải lên một địa chỉ HTTPS công khai để ứng dụng có thể truy cập. Hoặc đặt
ảnh trong `assets/images/`, khai báo thư mục đó trong `pubspec.yaml`, rồi đổi
widget `Image.network` thành `Image.asset` trong `ProductCard` và
`ProductDetailScreen`.

## Ghi chú

Dữ liệu hiện được đóng gói trong JSON cục bộ để ứng dụng chạy ngay, không cần
backend. Đây là nguồn JSON thực tế mà Flutter đọc và chuyển thành model, nhưng
không phải API mạng. Nút giỏ hàng hiện chỉ thông báo kết quả trên màn hình;
chưa lưu đơn hàng hay kết nối thanh toán.
