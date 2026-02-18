import 'package:flutter/foundation.dart';
import 'package:sellify_app/core/constants/app_strings.dart';
import 'package:sellify_app/services/product_services.dart';
import '../data/models/product_models.dart';

enum ProductState { initial, loading, loaded, error }

class ProductProvider extends ChangeNotifier {
  final ProductService _service = ProductService();

  ProductState _state = ProductState.initial;

  List<ProductModel> _products = [];
  List<ProductModel> _featuredProducts = [];
  List<ProductModel> _myProducts = [];

  List _myOrders = [];
  bool _ordersLoading = false;

  List get myOrders => _myOrders;
  bool get ordersLoading => _ordersLoading;

  String? _errorMessage;
  String _selectedCategory = CategoryStrings.all;
  String? _currentSearchQuery;

  ProductState get state => _state;
  List<ProductModel> get products => _products;
  List<ProductModel> get featuredProducts => _featuredProducts;
  List<ProductModel> get myProducts => _myProducts;
  String? get errorMessage => _errorMessage;
  String get selectedCategory => _selectedCategory;

  bool get isLoading => _state == ProductState.loading;
  bool get hasError => _state == ProductState.error;

  Future<void> loadProducts() async {
    _state = ProductState.loading;
    _errorMessage = null;
    _currentSearchQuery = null;

    try {
      _products = await _service.getAllProducts();
      _selectedCategory = CategoryStrings.all;
      _state = ProductState.loaded;
    } catch (e) {
      _state = ProductState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  Future<void> loadFeaturedProducts() async {
    try {
      _featuredProducts = await _service.getFeaturedProducts();
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to load featured products: $e');
    }
  }

  Future<void> loadMyProducts(String userId) async {
    _state = ProductState.loading;
    notifyListeners();

    try {
      _myProducts = await _service.getMyProducts(userId);
      _state = ProductState.loaded;
    } catch (e) {
      _state = ProductState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  Future<void> searchProducts({String? query}) async {
    _state = ProductState.loading;
    _errorMessage = null;
    _currentSearchQuery = query;
    notifyListeners();

    try {
      _products = await _service.searchProducts(
        query: query,
        category: _selectedCategory == CategoryStrings.all
            ? null
            : _selectedCategory,
      );
      _state = ProductState.loaded;
    } catch (e) {
      _state = ProductState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  Future<void> filterByCategory(String category) async {
    _selectedCategory = category;
    _state = ProductState.loading;
    notifyListeners();

    try {
      if (category == CategoryStrings.all) {
        _products = _currentSearchQuery == null
            ? await _service.getAllProducts()
            : await _service.searchProducts(query: _currentSearchQuery);
      } else {
        _products = await _service.searchProducts(
          category: category,
          query: _currentSearchQuery,
        );
      }

      _state = ProductState.loaded;
    } catch (e) {
      _state = ProductState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  Future<void> markProductAsSold(String productId) async {
    await _service.markProductAsSold(productId);

    _products = _products.map((product) {
      if (product.id == productId) {
        return product.copyWith(isSold: true);
      }
      return product;
    }).toList();

    _featuredProducts = _featuredProducts.map((product) {
      if (product.id == productId) {
        return product.copyWith(isSold: true);
      }
      return product;
    }).toList();

    _myProducts = _myProducts.map((product) {
      if (product.id == productId) {
        return product.copyWith(isSold: true);
      }
      return product;
    }).toList();

    notifyListeners();
  }

  Future<void> createOrder({
    required ProductModel product,
    required String buyerId,
    required String address,
  }) async {
    await _service.createOrder(
      buyerId: buyerId,
      product: product,
      address: address,
    );
  }

  Future<void> cancelOrder({
    required String orderId,
    required String productId,
    required String buyerId,
  }) async {
    try {
      await _service.cancelOrder(orderId: orderId, productId: productId);

      await loadMyOrders(buyerId);
      await refresh();
    } catch (e) {
      debugPrint("CANCEL ERROR: $e");
    }
  }

  Future<void> loadMyOrders(String buyerId) async {
    _ordersLoading = true;
    notifyListeners();

    try {
      _myOrders = await _service.getMyOrders(buyerId);
    } catch (e) {
      debugPrint('Failed to load orders: $e');
    }

    _ordersLoading = false;
    notifyListeners();
  }

  Future<void> resetSearch() async {
    _currentSearchQuery = null;
    _selectedCategory = CategoryStrings.all;
    _state = ProductState.loading;
    notifyListeners();

    try {
      _products = await _service.getAllProducts();
      _state = ProductState.loaded;
    } catch (e) {
      _state = ProductState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  Future<void> refresh() async {
    _currentSearchQuery = null;
    _selectedCategory = CategoryStrings.all;

    await loadProducts();
    await loadFeaturedProducts();
  }
}
