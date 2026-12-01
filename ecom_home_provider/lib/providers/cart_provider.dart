import 'package:material_ui/material_ui.dart';

import '../models/home_models.dart';

@immutable
class CartEntity {
  final Product product;
  final int quantity;

  const CartEntity({required this.product, required this.quantity});

  CartEntity copyWith({Product? product, int? quantity}) {
    return CartEntity(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }
}

class CartProvider extends ChangeNotifier {
  final Map<String, CartEntity> _items = {};

  Map<String, CartEntity> get items =>
      Map<String, CartEntity>.unmodifiable(_items);

  List<CartEntity> get entries => List.unmodifiable(_items.values);

  int get totalItems =>
      _items.values.fold(0, (sum, entry) => sum + entry.quantity);

  int get totalPrice => _items.values.fold(
    0,
    (sum, entry) => sum + (entry.product.price * entry.quantity),
  );

  void addToCart(Product product) {
    final existing = _items[product.id];
    if (existing == null) {
      _items[product.id] = CartEntity(product: product, quantity: 1);
    } else {
      _items[product.id] = existing.copyWith(quantity: existing.quantity + 1);
    }
    notifyListeners();
  }

  void incrementCartItem(String productId) {
    final existing = _items[productId];
    if (existing == null) return;
    _items[productId] = existing.copyWith(quantity: existing.quantity + 1);
    notifyListeners();
  }

  void decrementCartItem(String productId) {
    final existing = _items[productId];
    if (existing == null) return;
    if (existing.quantity <= 1) {
      _items.remove(productId);
    } else {
      _items[productId] = existing.copyWith(quantity: existing.quantity - 1);
    }
    notifyListeners();
  }

  void clear() {
    if (_items.isEmpty) return;
    _items.clear();
    notifyListeners();
  }
}
