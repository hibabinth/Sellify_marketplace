import 'package:sellify_app/data/models/product_models.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class WishlistService {
  final SupabaseClient _supabase = Supabase.instance.client;

  String? get _userId => _supabase.auth.currentUser?.id;

  Future<void> addToWishlist(String productId) async {
    if (_userId == null) return;

    await _supabase.from('wishlist').insert({
      'user_id': _userId,
      'product_id': productId,
    });
  }

  Future<void> removeFromWishlist(String productId) async {
    if (_userId == null) return;

    await _supabase
        .from('wishlist')
        .delete()
        .eq('user_id', _userId!)
        .eq('product_id', productId);
  }

  Future<List<ProductModel>> getWishlist() async {
    if (_userId == null) return [];

    final response = await _supabase
        .from('wishlist')
        .select('products(*)')
        .eq('user_id', _userId!);

    return (response as List)
        .map((e) => ProductModel.fromJson(e['products']))
        .toList();
  }
}
