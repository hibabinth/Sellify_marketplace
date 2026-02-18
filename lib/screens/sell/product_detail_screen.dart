import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:sellify_app/screens/chats/chats_screen.dart';
import 'package:sellify_app/services/chat_services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../data/models/product_models.dart';
import '../../providers/wishlist_provider.dart';
import '../../providers/cart_provider.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final isSold = product.isSold;

    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      bottomNavigationBar: _bottomBar(context, isSold),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [_imageWithWishlist(context, isSold), _content(context)],
        ),
      ),
    );
  }

  // ================= IMAGE =================

  Widget _imageWithWishlist(BuildContext context, bool isSold) {
    final wishlistProvider = context.watch<WishlistProvider>();
    final isWishlisted = wishlistProvider.isInWishlist(product.id);

    return Stack(
      children: [
        CachedNetworkImage(
          imageUrl: product.imageUrl ?? '',
          height: 280,
          width: double.infinity,
          fit: BoxFit.cover,
          placeholder: (_, __) => const SizedBox(
            height: 280,
            child: Center(child: CircularProgressIndicator()),
          ),
          errorWidget: (_, __, ___) =>
              const SizedBox(height: 280, child: Icon(Icons.image, size: 80)),
        ),

        if (isSold)
          Positioned.fill(
            child: Container(
              color: Colors.black54,
              alignment: Alignment.center,
              child: const Text(
                'SOLD OUT',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),

        Positioned(
          top: 16,
          right: 16,
          child: GestureDetector(
            onTap: () => wishlistProvider.toggleWishlist(product),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                isWishlisted ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ================= CONTENT =================

  Widget _content(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '₹ ${NumberFormat('#,##,###').format(product.price)}',
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(product.title, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 12),

          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 16),
              const SizedBox(width: 4),
              Expanded(child: Text(product.location ?? 'Unknown location')),
            ],
          ),

          const SizedBox(height: 20),

          const Text(
            'Description',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),

          Text(product.description),
          const SizedBox(height: 80), // prevents bottom bar overlap
        ],
      ),
    );
  }

  // ================= BOTTOM BAR =================

  Widget _bottomBar(BuildContext context, bool isSold) {
    final cartProvider = context.watch<CartProvider>();
    final isInCart = cartProvider.isInCart(product.id);

    final currentUser = Supabase.instance.client.auth.currentUser;
    final isMyProduct = currentUser?.id == product.userId;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Row(
        children: [
          /// CHAT BUTTON
          IconButton(
            icon: const Icon(Icons.chat_bubble_outline),
            onPressed: (isSold || isMyProduct)
                ? null
                : () async {
                    if (currentUser == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please login to start chatting'),
                        ),
                      );
                      return;
                    }

                    try {
                      final chatId = await ChatService.instance.createOrGetChat(
                        sellerId: product.userId,
                        productId: product.id,
                      );

                      if (!context.mounted) return;

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MessageScreen(chatId: chatId),
                        ),
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Failed to start chat')),
                      );
                    }
                  },
          ),

          const SizedBox(width: 12),

          /// ADD TO CART
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: (isSold || isInCart)
                    ? Colors.grey
                    : const Color(0xFF002F34),
              ),
              onPressed: (isSold || isInCart)
                  ? null
                  : () {
                      cartProvider.addToCart(product);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Added to cart')),
                      );
                    },
              child: Text(
                isSold
                    ? 'Sold Out'
                    : isInCart
                    ? 'Already in Cart'
                    : 'Add to Cart',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
