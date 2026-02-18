// import 'package:sellify_app/data/models/product_models.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class ProductRepository {
//   final SupabaseClient _supabase = Supabase.instance.client;

//   Future<List<ProductModel>> getAllProducts() async {
//     try {
//       final response = await _supabase
//           .from('products')
//           .select()
//           .order('created_at', ascending: false);

//       return (response as List)
//           .map((json) => ProductModel.fromJson(json))
//           .toList();
//     } catch (e) {
//       throw Exception('Failed to fetch products: $e');
//     }
//   }

//   Future<List<ProductModel>> searchProducts({
//     String? query,
//     String? category,
//   }) async {
//     try {
//       var request = _supabase.from('products').select();

//       if (query != null && query.isNotEmpty) {
//         request = request.ilike('title', '%$query%');
//       }

//       if (category != null && category.isNotEmpty && category != 'All') {
//         request = request.eq('category', category);
//       }

//       final response = await request.order('created_at', ascending: false);

//       return (response as List)
//           .map((json) => ProductModel.fromJson(json))
//           .toList();
//     } catch (e) {
//       throw Exception('Failed to search products: $e');
//     }
//   }

//   Future<List<ProductModel>> getFeaturedProducts() async {
//     try {
//       final response = await _supabase
//           .from('products')
//           .select()
//           .eq('featured', true)
//           .order('created_at', ascending: false)
//           .limit(10);

//       return (response as List)
//           .map((json) => ProductModel.fromJson(json))
//           .toList();
//     } catch (e) {
//       throw Exception('Failed to fetch featured products: $e');
//     }
//   }

//   Future<List<ProductModel>> getMyProducts(String userId) async {
//     try {
//       final response = await _supabase
//           .from('products')
//           .select()
//           .eq('user_id', userId)
//           .order('created_at', ascending: false);

//       return (response as List)
//           .map((json) => ProductModel.fromJson(json))
//           .toList();
//     } catch (e) {
//       throw Exception('Failed to fetch my ads: $e');
//     }
//   }
// }
