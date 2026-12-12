import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/product_service.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

// Màn hình chính: tải JSON, tìm kiếm và lọc sản phẩm theo thương hiệu.
class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  static const _categories = ['Tất cả', 'Nike', 'Adidas', 'Puma', 'Mizuno'];
  final _productService = ProductService();
  final _searchController = TextEditingController();
  late final Future<List<Product>> _productsFuture;
  String _selectedCategory = 'Tất cả';
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Chỉ tải dữ liệu một lần khi màn hình được tạo.
    _productsFuture = _productService.loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader()),
            SliverToBoxAdapter(child: _buildSearchField()),
            SliverToBoxAdapter(child: _buildPromoBanner()),
            SliverToBoxAdapter(child: _buildCategorySelector()),
            SliverToBoxAdapter(child: _buildSectionTitle()),
            FutureBuilder<List<Product>>(
              future: _productsFuture,
              builder: (context, snapshot) {
                // Hiện trạng thái tải, lỗi đọc JSON hoặc danh sách sản phẩm.
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (snapshot.hasError) {
                  return SliverFillRemaining(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text('Không thể tải sản phẩm: ${snapshot.error}'),
                      ),
                    ),
                  );
                }

                final products = _filterProducts(snapshot.data ?? []);
                if (products.isEmpty) {
                  return const SliverFillRemaining(
                    child: Center(child: Text('Không tìm thấy sản phẩm phù hợp.')),
                  );
                }

                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 28),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final product = products[index];
                        return ProductCard(
                          product: product,
                          onTap: () => _openProductDetails(product),
                        );
                      },
                      childCount: products.length,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      mainAxisExtent: 276,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Phần đầu trang giới thiệu cửa hàng và biểu tượng giỏ hàng.
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: const Color(0xFF176B45),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.sports_soccer,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 11),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SÂN CỎ STORE',
                  style: TextStyle(
                    color: Color(0xFF1E2922),
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Sẵn sàng ra sân chưa?',
                  style: TextStyle(color: Color(0xFF778079), fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            style: IconButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF1E2922),
            ),
            icon: const Icon(Icons.shopping_bag_outlined),
          ),
        ],
      ),
    );
  }

  // Ô tìm kiếm cập nhật danh sách ngay khi người dùng nhập.
  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _searchQuery = value.trim()),
        decoration: InputDecoration(
          hintText: 'Tìm giày, thương hiệu...',
          hintStyle: const TextStyle(color: Color(0xFF929A94), fontSize: 14),
          prefixIcon: const Icon(Icons.search, color: Color(0xFF176B45)),
          suffixIcon: _searchQuery.isEmpty
              ? null
              : IconButton(
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                  icon: const Icon(Icons.close),
                ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // Banner khuyến mãi được vẽ bằng widget, không cần thêm gói hình ảnh.
  Widget _buildPromoBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Container(
        height: 158,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF176B45),
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(
            colors: [Color(0xFF176B45), Color(0xFF0D4930)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            const Positioned(
              right: -5,
              bottom: -27,
              child: Icon(
                Icons.sports_soccer,
                color: Color(0x22FFFFFF),
                size: 150,
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'TỰ TIN LÀM CHỦ\\nTRẬN ĐẤU',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    height: 1.18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 9),
                const Text(
                  'Ưu đãi đến 20% cho giày đá bóng',
                  style: TextStyle(color: Color(0xFFD8E9DD), fontSize: 12),
                ),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFC857),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'KHÁM PHÁ NGAY',
                    style: TextStyle(
                      color: Color(0xFF243128),
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Danh sách nút lọc theo hãng; bộ lọc áp dụng trên dữ liệu JSON.
  Widget _buildCategorySelector() {
    return SizedBox(
      height: 64,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 8),
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = category == _selectedCategory;
          return ChoiceChip(
            label: Text(category),
            selected: isSelected,
            onSelected: (_) => setState(() => _selectedCategory = category),
            showCheckmark: false,
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFF5F6962),
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
            selectedColor: const Color(0xFF176B45),
            backgroundColor: Colors.white,
            side: BorderSide.none,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          );
        },
      ),
    );
  }

  // Tiêu đề và số lượng sản phẩm phù hợp với điều kiện lọc hiện tại.
  Widget _buildSectionTitle() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 13),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'Giày nổi bật',
              style: TextStyle(
                color: Color(0xFF1E2922),
                fontSize: 19,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          Text(
            _selectedCategory == 'Tất cả' ? 'Bộ sưu tập' : _selectedCategory,
            style: const TextStyle(
              color: Color(0xFF778079),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Lọc theo thương hiệu và nội dung tên sản phẩm.
  List<Product> _filterProducts(List<Product> products) {
    return products.where((product) {
      final matchesCategory =
          _selectedCategory == 'Tất cả' || product.category == _selectedCategory;
      final query = _searchQuery.toLowerCase();
      final matchesSearch = product.name.toLowerCase().contains(query) ||
          product.brand.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  // Dùng Navigator truyền đúng sản phẩm được chọn sang màn hình chi tiết.
  void _openProductDetails(Product product) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => ProductDetailScreen(product: product),
      ),
    );
  }
}
