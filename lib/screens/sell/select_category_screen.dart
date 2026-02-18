import 'package:flutter/material.dart';
import 'package:sellify_app/core/constants/app_strings.dart';
import 'add_product_form_screen.dart';

class SelectCategoryScreen extends StatelessWidget {
  const SelectCategoryScreen({super.key});

  final List<String> categories = const [
    CategoryStrings.mobileCategory,
    CategoryStrings.electronicsCategory,
    CategoryStrings.vehiclesCategory,
    CategoryStrings.furnitureCategory,
    CategoryStrings.fashionCategory,
    CategoryStrings.booksCategory,
    CategoryStrings.propertyCategory,
    CategoryStrings.othersCategory,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(CategoryStrings.selectCategory)),
      body: ListView.separated(
        itemCount: categories.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final category = categories[index];
          return ListTile(
            title: Text(category),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddProductFormScreen(category: category),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
