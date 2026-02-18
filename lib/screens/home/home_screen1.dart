import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sellify_app/core/constants/app_strings.dart';
import 'package:sellify_app/providers/auth_provider1.dart';
import 'package:sellify_app/providers/product_provider.dart';
import 'package:sellify_app/widgets/home_app_bar.dart';
import 'package:sellify_app/widgets/home/category_list_widget.dart';
import 'package:sellify_app/widgets/home/featured_products_widget.dart';
import 'package:sellify_app/widgets/product_grid_widget.dart';
import 'package:sellify_app/widgets/search_bar_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _selectedCategory = CategoryStrings.all;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<ProductProvider>();
      provider.loadProducts();
      provider.loadFeaturedProducts();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: HomeAppBar(authProvider: authProvider),
      body: RefreshIndicator(
        onRefresh: () => context.read<ProductProvider>().refresh(),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: SearchBarWidget(
                controller: _searchController,
                onSubmitted: _onSearchSubmitted,
                onClear: _onSearchCleared,
              ),
            ),

            SliverToBoxAdapter(
              child: CategoryListWidget(
                selectedCategory: _selectedCategory,
                onCategorySelected: (category) {
                  setState(() {
                    _selectedCategory = category;
                  });

                  context.read<ProductProvider>().filterByCategory(category);
                },
              ),
            ),

            const SliverToBoxAdapter(child: FeaturedProductsWidget()),

            const ProductGridWidget(),
          ],
        ),
      ),
    );
  }

  void _onSearchSubmitted(String value) {
    if (value.isNotEmpty) {
      context.read<ProductProvider>().searchProducts(query: value);
    }
  }

  void _onSearchCleared() {
    _searchController.clear();

    setState(() {
      _selectedCategory = CategoryStrings.all;
    });

    context.read<ProductProvider>().refresh();
  }
}
