import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sellify_app/providers/product_provider.dart';
import 'package:sellify_app/widgets/home/category_item_widget.dart';

class CategoryListWidget extends StatelessWidget {
  const CategoryListWidget({
    Key? key,
    required String selectedCategory,
    required Null Function(dynamic category) onCategorySelected,
  }) : super(key: key);

  static const List<Map<String, dynamic>> categories = [
    {'name': 'All', 'icon': Icons.apps},
    {'name': 'Mobiles', 'icon': Icons.phone_android},
    {'name': 'Vehicles', 'icon': Icons.directions_car},
    {'name': 'Property', 'icon': Icons.home},
    {'name': 'Electronics', 'icon': Icons.laptop},
    {'name': 'Bikes', 'icon': Icons.two_wheeler},
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (context, provider, _) {
        return Container(
          height: 100,
          margin: const EdgeInsets.only(bottom: 16),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              final isSelected = provider.selectedCategory == category['name'];

              return CategoryItemWidget(
                name: category['name'] as String,
                icon: category['icon'] as IconData,
                isSelected: isSelected,
                onTap: () =>
                    provider.filterByCategory(category['name'] as String),
              );
            },
          ),
        );
      },
    );
  }
}
