import 'package:flutter/foundation.dart';
import '../data/models/product_models.dart';

class CartProvider extends ChangeNotifier {
  final List<ProductModel> _cartItems = [];

  List<ProductModel> get cartItems => _cartItems;

  bool isInCart(String productId) {
    return _cartItems.any((item) => item.id == productId);
  }

  void addToCart(ProductModel product) {
    if (!isInCart(product.id)) {
      _cartItems.add(product);
      notifyListeners();
    }
  }

  void removeFromCart(String productId) {
    _cartItems.removeWhere((item) => item.id == productId);
    notifyListeners();
  }

  double get totalPrice {
    return _cartItems.fold(0, (sum, item) => sum + item.price);
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}
