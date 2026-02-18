import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sellify_app/providers/auth_provider1.dart';
import 'package:sellify_app/providers/product_provider.dart';
import 'package:sellify_app/screens/sell/product_detail_screen.dart';
import 'package:sellify_app/widgets/product_card_widget.dart';

class MyAdsScreen extends StatefulWidget {
  const MyAdsScreen({super.key});

  @override
  State<MyAdsScreen> createState() => _MyAdsScreenState();
}

class _MyAdsScreenState extends State<MyAdsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final auth = context.read<AuthProvider>();
      if (auth.user != null) {
        context.read<ProductProvider>().loadMyProducts(auth.user!.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<AuthProvider, ProductProvider>(
      builder: (context, authProvider, productProvider, _) {
        if (authProvider.user == null) {
          return const Center(child: Text("Please login to view your ads"));
        }

        if (productProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final myProducts = productProvider.myProducts;

        if (myProducts.isEmpty) {
          return const Center(child: Text("You have no ads yet"));
        }

        return GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: myProducts.length,
          itemBuilder: (context, index) {
            return ProductCardWidget(
              product: myProducts[index],
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ProductDetailScreen(product: myProducts[index]),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
