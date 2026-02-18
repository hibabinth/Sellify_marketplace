import 'package:sellify_app/core/constants/app_strings.dart';
import 'package:sellify_app/data/models/product_models.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProductService {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// ================= GET ALL PRODUCTS =================
  Future<List<ProductModel>> getAllProducts() async {
    final currentUserId = _supabase.auth.currentUser?.id;

    final response = await _supabase
        .from('products')
        .select()
        .eq('is_sold', false)
        .order('created_at', ascending: false);

    final products = (response as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();

    /// Remove current user's products
    if (currentUserId != null) {
      return products.where((p) => p.userId != currentUserId).toList();
    }

    return products;
  }

  /// ================= FEATURED =================
  Future<List<ProductModel>> getFeaturedProducts() async {
    final currentUserId = _supabase.auth.currentUser?.id;

    final response = await _supabase
        .from('products')
        .select()
        .eq('featured', true)
        .eq('is_sold', false)
        .order('created_at', ascending: false);

    final products = (response as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();

    if (currentUserId != null) {
      return products.where((p) => p.userId != currentUserId).toList();
    }

    return products;
  }

  /// ================= ADD PRODUCT =================
  Future<ProductModel> addProduct(ProductModel product) async {
    final response = await _supabase
        .from('products')
        .insert(product.toJson())
        .select()
        .single();

    return ProductModel.fromJson(response);
  }

  /// ================= GET PRODUCT BY ID =================
  Future<ProductModel> getProductById(String id) async {
    final response = await _supabase
        .from('products')
        .select()
        .eq('id', id)
        .single();

    return ProductModel.fromJson(response);
  }

  /// ================= MY PRODUCTS =================
  Future<List<ProductModel>> getMyProducts(String userId) async {
    final response = await _supabase
        .from('products')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    return (response as List).map((e) => ProductModel.fromJson(e)).toList();
  }

  /// ================= MARK SOLD =================
  Future<void> markProductAsSold(String productId) async {
    await _supabase
        .from('products')
        .update({'is_sold': true})
        .eq('id', productId);
  }

  /// ================= CREATE ORDER =================
  Future<void> createOrder({
    required String buyerId,
    required ProductModel product,
    required String address,
  }) async {
    await _supabase.from('orders').insert({
      'buyer_id': buyerId,
      'product_id': product.id,
      'seller_id': product.userId,
      'address': address,
      'payment_status': 'paid',
      'order_status': 'pending',
    });

    await markProductAsSold(product.id);
  }

  /// ================= CANCEL ORDER =================
  Future<void> cancelOrder({
    required String orderId,
    required String productId,
  }) async {
    await _supabase
        .from('orders')
        .update({'order_status': 'cancelled'})
        .eq('id', orderId);

    await _supabase
        .from('products')
        .update({'is_sold': false})
        .eq('id', productId);
  }

  /// ================= MY ORDERS =================
  Future<List> getMyOrders(String buyerId) async {
    final response = await _supabase
        .from('orders')
        .select('*, products(*)')
        .eq('buyer_id', buyerId)
        .order('created_at', ascending: false);

    return response;
  }

  Future<List<ProductModel>> searchProducts({
    String? category,
    String? query,
  }) async {
    final currentUserId = _supabase.auth.currentUser?.id;

    var request = _supabase.from('products').select().eq('is_sold', false);

    if (category != null && category != CategoryStrings.all) {
      request = request.eq('category', category);
    }

    if (query != null && query.trim().isNotEmpty) {
      request = request.ilike('title', '%$query%');
    }

    final response = await request.order('created_at', ascending: false);

    final products = (response as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();

    if (currentUserId != null) {
      return products.where((p) => p.userId != currentUserId).toList();
    }

    return products;
  }
}
