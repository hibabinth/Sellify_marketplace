import 'dart:io';

import 'package:flutter/material.dart';
import 'package:sellify_app/data/models/product_models.dart';
import 'package:sellify_app/data/repositories/seller_product_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SellProductProvider extends ChangeNotifier {
  final SellerProductRepository _repo = SellerProductRepository();

  bool isSubmitting = false;
  List<ProductModel> myAds = [];

  Future<void> submitProduct({
    required String title,
    required String description,
    required String location,
    required double price,
    required String category,
    String? condition,
    required File image,
  }) async {
    isSubmitting = true;
    notifyListeners();

    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) throw 'User not logged in';

    final imageUrl = await _repo.uploadImage(image);

    final product = ProductModel(
      id: '',
      title: title,
      description: description,
      price: price,
      category: category,
      location: location,
      condition: condition,
      imageUrl: imageUrl,
      userId: user.id,
      createdAt: DateTime.now(),
    );

    await _repo.createProduct(product);

    myAds.insert(0, product);
    notifyListeners();

    isSubmitting = false;
    notifyListeners();
  }

  Future<void> loadMyAds() async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;

    myAds = await _repo.getMyAds(user.id);
    notifyListeners();
  }
}
