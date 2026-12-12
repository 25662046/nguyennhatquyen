import 'package:flutter/material.dart';

import '../models/product.dart';

// Màn hình chi tiết nhận sản phẩm được chọn từ danh sách.
class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({required this.product, super.key});

  final Product product;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int? _selectedSize;

  @override
  void initState() {
    super.initState();
    // Chọn sẵn cỡ đầu tiên để người dùng có thể thêm sản phẩm nhanh.
    _selectedSize =
        widget.product.sizes.isEmpty ? null : widget.product.sizes.first;
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildProductImage(product)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 23, 22, 110),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBrandAndRating(product),
                    const SizedBox(height: 10),
                    Text(
                      product.name,
                      style: const TextStyle(
                        color: Color(0xFF1E2922),
                        fontSize: 25,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${_formatPrice(product.price)} đ',
                      style: const TextStyle(
                        color: Color(0xFF176B45),
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    if (product.oldPrice != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        '${_formatPrice(product.oldPrice!)} đ',
                        style: const TextStyle(
                          color: Color(0xFF929A94),
                          fontSize: 14,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                    const SizedBox(height: 22),
                    const Text(
                      'MÔ TẢ SẢN PHẨM',
                      style: TextStyle(
                        color: Color(0xFF1E2922),
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      product.description,
                      style: const TextStyle(
                        color: Color(0xFF68726B),
                        fontSize: 14,
                        height: 1.55,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildSizes(product),
                    const SizedBox(height: 23),
                    _buildFeatureRow(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // Nút mua hàng cố định ở cuối trang và nhắc chọn cỡ nếu cần.
      bottomNavigationBar: _buildAddToCartButton(product),
    );
  }

  // Ảnh lớn của sản phẩm, nút quay lại và nút yêu thích.
  Widget _buildProductImage(Product product) {
    return SizedBox(
      height: 345,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            product.imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const ColoredBox(
              color: Color(0xFFE9EFE9),
              child: Center(
                child: Icon(
                  Icons.sports_soccer,
                  size: 100,
                  color: Color(0xFF176B45),
                ),
              ),
            ),
          ),
          Positioned(
            top: 12,
            left: 15,
            child: _roundIconButton(
              icon: Icons.arrow_back,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          Positioned(
            top: 12,
            right: 15,
            child: _roundIconButton(
              icon: Icons.favorite_border,
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  // Thông tin thương hiệu, điểm đánh giá và số lượt nhận xét.
  Widget _buildBrandAndRating(Product product) {
    return Row(
      children: [
        Text(
          product.brand.toUpperCase(),
          style: const TextStyle(
            color: Color(0xFF176B45),
            fontSize: 11,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),
        const Spacer(),
        const Icon(Icons.star, color: Color(0xFFF4AE36), size: 17),
        const SizedBox(width: 4),
        Text(
          '${product.rating} (${product.reviewCount} đánh giá)',
          style: const TextStyle(color: Color(0xFF68726B), fontSize: 12),
        ),
      ],
    );
  }

  // Các cỡ giày có sẵn; cỡ người dùng chọn được tô màu để dễ nhận biết.
  Widget _buildSizes(Product product) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'CHỌN KÍCH CỠ (EU)',
          style: TextStyle(
            color: Color(0xFF1E2922),
            fontSize: 12,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 9,
          runSpacing: 9,
          children: product.sizes.map((size) {
            final isSelected = size == _selectedSize;
            return ChoiceChip(
              label: Text('$size'),
              selected: isSelected,
              onSelected: (_) => setState(() => _selectedSize = size),
              showCheckmark: false,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : const Color(0xFF59645C),
                fontWeight: FontWeight.w700,
              ),
              selectedColor: const Color(0xFF176B45),
              backgroundColor: const Color(0xFFF4F6F3),
              side: BorderSide.none,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // Tóm tắt các chính sách cửa hàng để trang chi tiết đủ thông tin mua hàng.
  Widget _buildFeatureRow() {
    return const Row(
      children: [
        Expanded(
          child: _FeatureItem(
            icon: Icons.local_shipping_outlined,
            label: 'Giao hàng nhanh',
          ),
        ),
        Expanded(
          child: _FeatureItem(
            icon: Icons.verified_outlined,
            label: 'Chính hãng',
          ),
        ),
        Expanded(
          child: _FeatureItem(
            icon: Icons.sync,
            label: 'Đổi size 7 ngày',
          ),
        ),
      ],
    );
  }

  // Nút tròn dùng cho các thao tác trên ảnh.
  Widget _roundIconButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: const Color(0xFF1E2922)),
      ),
    );
  }

  // Báo kết quả thêm giỏ hàng; đây là thao tác giao diện mẫu, chưa dùng backend.
  Widget _buildAddToCartButton(Product product) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
        child: SizedBox(
          height: 54,
          child: FilledButton.icon(
            onPressed: () {
              if (_selectedSize == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Vui lòng chọn kích cỡ giày.')),
                );
                return;
              }
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Đã thêm ${product.name}, size $_selectedSize vào giỏ hàng.',
                  ),
                ),
              );
            },
            icon: const Icon(Icons.shopping_bag_outlined),
            label: const Text(
              'THÊM VÀO GIỎ HÀNG',
              style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 0.5),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF176B45),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Một ô thông tin chính sách gồm biểu tượng và nhãn ngắn.
class _FeatureItem extends StatelessWidget {
  const _FeatureItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF176B45), size: 21),
        const SizedBox(height: 7),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Color(0xFF68726B), fontSize: 10),
        ),
      ],
    );
  }
}

// Định dạng giá sản phẩm theo nhóm hàng nghìn, dùng dấu chấm.
String _formatPrice(int price) {
  return price.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (match) => '.',
      );
}
