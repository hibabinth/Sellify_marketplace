import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sellify_app/providers/product_provider.dart';
import 'package:sellify_app/screens/sell/product_detail_screen.dart';
import '../../../data/models/product_models.dart';
import 'product_card_widget.dart';

class ProductGridWidget extends StatelessWidget {
  const ProductGridWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();

    if (provider.isLoading) {
      return const SliverFillRemaining(
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (provider.hasError) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error, size: 60),
              const SizedBox(height: 12),
              Text(provider.errorMessage ?? 'Error'),
              ElevatedButton(
                onPressed: provider.loadProducts,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final List<ProductModel> products = provider.products;

    if (products.isEmpty) {
      return const SliverFillRemaining(
        child: Center(child: Text('No products found')),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.all(12),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate((context, index) {
          final product = products[index];

          return ProductCardWidget(
            product: product,
            onTap: () {
              debugPrint(' NAVIGATING TO DETAIL');

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailScreen(product: product),
                ),
              );
            },
          );
        }, childCount: products.length),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.68,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
      ),
    );
  }
}
