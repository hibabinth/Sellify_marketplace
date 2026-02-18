import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sellify_app/providers/product_provider.dart';
import 'package:sellify_app/widgets/home/featured_product_card.dart';

class FeaturedProductsWidget extends StatelessWidget {
  const FeaturedProductsWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (context, provider, _) {
        if (provider.featuredProducts.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Featured Products',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: provider.featuredProducts.length,
                itemBuilder: (context, index) {
                  return FeaturedProductCard(
                    product: provider.featuredProducts[index],
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }
}
