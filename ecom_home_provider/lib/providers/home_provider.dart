import 'package:material_ui/material_ui.dart';

import '../models/home_models.dart';

class HomeProvider extends ChangeNotifier {
  HomeProvider(HomeData data)
    : banners = data.banners,
      quickCategories = data.quickCategories,
      categories = data.categories,
      _allProducts = data.products,
      flashDeals = List<Product>.unmodifiable(
        data.products.where((product) => product.isFlashDeal),
      ),
      _filteredProducts = data.products;

  final List<BannerItem> banners;
  final List<QuickCategory> quickCategories;
  final List<String> categories;
  final List<Product> _allProducts;
  final List<Product> flashDeals;

  int _currentBannerIndex = 0;
  String _selectedCategory = 'For You';
  List<Product> _filteredProducts;
  final Set<String> _favoriteIds = {};
  // final Map<String, int> _cartItems = {};
  int _bottomNavIndex = 0;

  int get currentBannerIndex => _currentBannerIndex;
  String get selectedCategory => _selectedCategory;
  List<Product> get filteredProduct => _filteredProducts;
  int get bottomNavIndex => _bottomNavIndex;
  bool isFavorite(String productId) => _favoriteIds.contains(productId);

  void setBannerIdex(int index) {
    if (_currentBannerIndex == index) return;
    _currentBannerIndex = index;
    notifyListeners();
  }

  void selectCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    _filteredProducts = category == 'For You'
        ? _allProducts
        : List<Product>.unmodifiable(
            _allProducts.where((product) => product.category == category),
          );
    notifyListeners();
  }

  void _toggleFavorite(String productId) {
    if (_favoriteIds.contains(productId)) {
      _favoriteIds.remove(productId);
    } else {
      _favoriteIds.add(productId);
    }
    notifyListeners();
  }

  void setBottomNavIndex(int index) {
    if (_bottomNavIndex == index) return;
    _bottomNavIndex = index;
    notifyListeners();
  }
}
