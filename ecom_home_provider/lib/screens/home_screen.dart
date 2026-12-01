import 'package:ecom_home_provider/screens/widgets/banner_caraousel.dart';
import 'package:ecom_home_provider/screens/widgets/product_grid.dart';
import 'package:ecom_home_provider/screens/widgets/trust_strip.dart';
import 'package:ecom_home_provider/screens/widgets/vouchers_and_flash_deals.dart';
import 'package:material_ui/material_ui.dart';

import '../data/dummy_data.dart';
import '../models/home_models.dart';
import '../theme/app_theme.dart';
import 'widgets/category_tabs.dart';
import 'widgets/product_card.dart';
import 'widgets/quick_catories_row.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeData _homeData = loadDummyHomeData();
  late final PageController _bannerController = PageController();

  int _currentBannerIndex = 0;
  final Set<String> _collectedVoucherIds = {};
  String _selectedCategory = 'For You';
  final Set<String> _favoriteIds = {};
  final Map<String, int> _cartItems = {};
  int _bottomNavIndex = 0;

  bool get _allVouchersCollected =>
      _homeData.vouchers.isNotEmpty &&
      _homeData.vouchers.every((v) => _collectedVoucherIds.contains(v.id));

  int get _totalCartItems =>
      _cartItems.values.fold(0, (sum, count) => sum + count);

  int get _totalCartPrice {
    var total = 0;
    for (final entry in _cartItems.entries) {
      final product = _homeData.products.firstWhere((p) => p.id == entry.key);
      total += product.price * entry.value;
    }
    return total;
  }

  List<Product> get _filteredProducts {
    if (_selectedCategory == 'For You') {
      return _homeData.products;
    }
    return _homeData.products
        .where((product) => product.category == _selectedCategory)
        .toList();
  }

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  void _selectCategory(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  void _toggleFavorite(String productId) {
    setState(() {
      if (_favoriteIds.contains(productId)) {
        _favoriteIds.remove(productId);
      } else {
        _favoriteIds.add(productId);
      }
    });
  }

  void _toggleVoucher(String id) {
    setState(() {
      if (_collectedVoucherIds.contains(id)) {
        _collectedVoucherIds.remove(id);
      } else {
        _collectedVoucherIds.add(id);
      }
    });
  }

  void _collectAllVouchers() {
    setState(() {
      for (final voucher in _homeData.vouchers) {
        _collectedVoucherIds.add(voucher.id);
      }
    });
  }

  void _addToCart(Product product) {
    setState(() {
      _cartItems.update(product.id, (count) => count + 1, ifAbsent: () => 1);
    });
  }

  void _incrementCartItem(String productId) {
    setState(() {
      _cartItems.update(productId, (count) => count + 1, ifAbsent: () => 1);
    });
  }

  void _decrementCartItem(String productId) {
    setState(() {
      final current = _cartItems[productId] ?? 0;
      if (current <= 1) {
        _cartItems.remove(productId);
      } else {
        _cartItems[productId] = current - 1;
      }
    });
  }

  void _clearCart() {
    setState(() {
      _cartItems.clear();
    });
  }

  void _showFeedback(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
      );
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('🔴 [setState] ENTIRE HomeScreen rebuilt');

    return Scaffold(
      body: switch (_bottomNavIndex) {
        0 => CustomScrollView(
          key: const PageStorageKey<String>('home_feed_scroll'),
          slivers: [
            _buildSliverAppBar(context),
            SliverToBoxAdapter(child: TrustStrip()),
            SliverToBoxAdapter(child: QuickCatoriesRow()),
            SliverToBoxAdapter(child: VouchersAndFlashDeals()),
            SliverPersistentHeader(
              pinned: true,
              delegate: CategoryTabsHeaderDelegate(),
            ),
            ProductGrid(),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
        1 => _buildPlaceholderTab(
          icon: Icons.chat_bubble_outline_rounded,
          title: 'Messages',
          subtitle: '3 unread seller updates',
        ),
        2 => _buildCartTab(),
        _ => _buildPlaceholderTab(
          icon: Icons.person_outline_rounded,
          title: 'Account',
          subtitle: 'Orders, wishlist & voucher wallet',
        ),
      },
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 248,
      toolbarHeight: 60,
      backgroundColor: AppColors.primaryOrange,
      titleSpacing: 12,
      title: _buildSearchBar(),
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.pin,
        background: BannerCaraousel(),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.only(left: 12, right: 4),
      child: Row(
        children: [
          const Icon(
            Icons.search_rounded,
            color: AppColors.textSecondary,
            size: 20,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: GestureDetector(
              onTap: () => _showFeedback('Search bar tapped (UI demo)'),
              child: const Text(
                'Search in Daraz...',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: () => _showFeedback('Camera search tapped'),
            icon: const Icon(
              Icons.camera_alt_outlined,
              color: AppColors.textSecondary,
              size: 19,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            tooltip: 'Visual search',
          ),
          GestureDetector(
            onTap: () => _showFeedback('Search triggered'),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.accentPink,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'Search',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductGrid() {
    final products = _filteredProducts;
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          mainAxisExtent: 284,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) => ProductCard(product: products[index]),
          childCount: products.length,
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    final total = _totalCartItems;
    debugPrint('   🔴 Rebuilt BottomNavBar (cart: $total)');

    return BottomNavigationBar(
      currentIndex: _bottomNavIndex,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primaryOrange,
      unselectedItemColor: AppColors.textSecondary,
      selectedFontSize: 11.5,
      unselectedFontSize: 11,
      onTap: (index) {
        setState(() {
          _bottomNavIndex = index;
        });
      },
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: _buildNavBadgeIcon(
            icon: Icons.chat_bubble_outline_rounded,
            badgeText: '3',
            showBadge: true,
          ),
          label: 'Messages',
        ),
        BottomNavigationBarItem(
          icon: _buildNavBadgeIcon(
            icon: Icons.shopping_cart_outlined,
            badgeKey: const Key('cart_badge'),
            badgeText: total > 99 ? '99+' : '$total',
            showBadge: total > 0,
          ),
          label: 'Cart',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person_outline_rounded),
          label: 'Account',
        ),
      ],
    );
  }

  Widget _buildNavBadgeIcon({
    required IconData icon,
    required String badgeText,
    required bool showBadge,
    Key? badgeKey,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(icon),
        if (showBadge)
          Positioned(
            right: -10,
            top: -5,
            child: Container(
              key: badgeKey,
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              decoration: BoxDecoration(
                color: AppColors.accentPink,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                badgeText,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCartTab() {
    final entries = _cartItems.entries.toList();
    return SafeArea(
      child: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'My Cart ($_totalCartItems)',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (entries.isNotEmpty)
                  TextButton(onPressed: _clearCart, child: const Text('Clear')),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.borderSubtle),
          Expanded(
            child: entries.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.shopping_cart_outlined,
                          size: 56,
                          color: AppColors.textSecondary,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Your cart is empty',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: entries.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final entry = entries[index];
                      final product = _homeData.products.firstWhere(
                        (p) => p.id == entry.key,
                      );
                      final accent = colorFromHex(product.accentColorHex);
                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.borderSubtle),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                iconFromName(product.iconName),
                                color: accent,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '৳${product.price}',
                                    style: const TextStyle(
                                      color: AppColors.primaryOrange,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  onPressed: () =>
                                      _decrementCartItem(product.id),
                                  icon: const Icon(Icons.remove_circle_outline),
                                  color: AppColors.textSecondary,
                                  iconSize: 20,
                                ),
                                Text(
                                  '${entry.value}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () =>
                                      _incrementCartItem(product.id),
                                  icon: const Icon(Icons.add_circle_outline),
                                  color: AppColors.primaryOrange,
                                  iconSize: 20,
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
          if (entries.isNotEmpty)
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        '৳$_totalCartPrice',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryOrange,
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () => _showFeedback('Checkout demo complete!'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryOrange,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Checkout'),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPlaceholderTab({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 54, color: AppColors.primaryOrange),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
