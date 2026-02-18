import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sellify_app/providers/product_provider.dart';
import 'package:sellify_app/widgets/home/product_card.dart';

class ProductsGridWidget extends StatelessWidget {
  const ProductsGridWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (provider.hasError) {
          return SliverFillRemaining(child: _buildErrorState(provider));
        }

        if (provider.products.isEmpty) {
          return SliverFillRemaining(child: _buildEmptyState());
        }

        return SliverGrid(
          delegate: SliverChildBuilderDelegate((context, index) {
            return ProductCard(product: provider.products[index]);
          }, childCount: provider.products.length),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
        );
      },
    );
  }

  Widget _buildErrorState(ProductProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 60, color: Colors.red),
          const SizedBox(height: 16),
          Text(provider.errorMessage ?? 'Something went wrong'),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: provider.loadProducts,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  static Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.shopping_bag_outlined, size: 60, color: Colors.grey),
          const SizedBox(height: 16),
          const Text('No products found'),
        ],
      ),
    );
  }
}
