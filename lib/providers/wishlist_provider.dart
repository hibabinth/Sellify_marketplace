import 'package:flutter/material.dart';
import 'package:sellify_app/data/models/product_models.dart';
import 'package:sellify_app/services/wishlist_service.dart';

class WishlistProvider extends ChangeNotifier {
  final WishlistService _service = WishlistService();

  List<ProductModel> _wishlist = [];
  bool _isLoading = false;
  bool _isProcessing = false;

  List<ProductModel> get wishlist => _wishlist;
  bool get isLoading => _isLoading;
  bool get isProcessing => _isProcessing;

  bool isInWishlist(String productId) {
    return _wishlist.any((p) => p.id == productId);
  }

  Future<void> loadWishlist() async {
    _isLoading = true;
    notifyListeners();

    try {
      _wishlist = await _service.getWishlist();
    } catch (e) {
      debugPrint("Wishlist load error: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> toggleWishlist(ProductModel product) async {
    if (_isProcessing) return;

    _isProcessing = true;
    notifyListeners();

    final exists = isInWishlist(product.id);

    try {
      if (exists) {
        await _service.removeFromWishlist(product.id);
        _wishlist.removeWhere((p) => p.id == product.id);
      } else {
        await _service.addToWishlist(product.id);
        _wishlist.add(product);
      }
    } catch (e) {
      debugPrint("Wishlist toggle error: $e");
    }

    _isProcessing = false;
    notifyListeners();
  }

  Future<void> resetAndLoad() async {
    _wishlist = [];
    notifyListeners();
    await loadWishlist();
  }

  void clear() {
    _wishlist.clear();
    notifyListeners();
  }
}
