import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/models/product_models.dart';

class SellerProductRepository {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<String> uploadImage(File file) async {
    try {
      if (!await file.exists()) {
        throw Exception('Image file does not exist');
      }

      final fileExtension = file.path.split('.').last.toLowerCase();
      final fileName =
          '${DateTime.now().millisecondsSinceEpoch}.$fileExtension';

      print(' Uploading image: $fileName');
      print(' File size: ${await file.length()} bytes');

      final uploadPath = await _supabase.storage
          .from('product-images')
          .upload(
            fileName,
            file,
            fileOptions: FileOptions(cacheControl: '3600', upsert: false),
          );

      print(' Upload successful: $uploadPath');

      final publicUrl = _supabase.storage
          .from('product-images')
          .getPublicUrl(fileName);

      print('Public URL: $publicUrl');

      return publicUrl;
    } catch (e) {
      print(' Upload error: $e');
      rethrow;
    }
  }

  Future<ProductModel> createProduct(ProductModel product) async {
    final response = await _supabase
        .from('products')
        .insert(product.toJson())
        .select()
        .single();

    return ProductModel.fromJson(response);
  }

  Future<List<ProductModel>> getMyAds(String userId) async {
    try {
      print(' Fetching ads for user: $userId');

      final res = await _supabase
          .from('products')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      print(' Fetched ${(res as List).length} products');

      return (res as List).map((e) => ProductModel.fromJson(e)).toList();
    } catch (e) {
      print(' Fetch products error: $e');
      rethrow;
    }
  }
}
