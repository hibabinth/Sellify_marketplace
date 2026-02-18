import 'package:flutter/material.dart';
import 'package:sellify_app/core/constants/app_strings.dart';

class CategoryListWidget extends StatelessWidget {
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const CategoryListWidget({
    Key? key,
    required this.selectedCategory,
    required this.onCategorySelected,
  }) : super(key: key);

  static final List<Map<String, dynamic>> categories = [
    {'name': CategoryStrings.all, 'icon': Icons.apps},
    {'name': CategoryStrings.mobileCategory, 'icon': Icons.phone_android},
    {'name': CategoryStrings.vehiclesCategory, 'icon': Icons.directions_car},
    {'name': CategoryStrings.propertyCategory, 'icon': Icons.home},
    {'name': CategoryStrings.electronicsCategory, 'icon': Icons.laptop},
    {'name': CategoryStrings.bikeCategory, 'icon': Icons.two_wheeler},
    {'name': CategoryStrings.furnitureCategory, 'icon': Icons.table_bar},
    {'name': CategoryStrings.fashionCategory, 'icon': Icons.checkroom},
    {'name': CategoryStrings.booksCategory, 'icon': Icons.menu_book},
    {'name': CategoryStrings.othersCategory, 'icon': Icons.other_houses},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildCategoryRow(context, 0, 5),
          const SizedBox(height: 10),
          _buildCategoryRow(context, 5, 10),
        ],
      ),
    );
  }

  Widget _buildCategoryRow(BuildContext context, int startIndex, int endIndex) {
    final screenWidth = MediaQuery.of(context).size.width;
    final itemWidth = (screenWidth - 24 - 40) / 5; // padding and spacing
    final itemHeight = itemWidth * 1.1;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(5, (index) {
          final categoryIndex = startIndex + index;
          if (categoryIndex >= categories.length || categoryIndex >= endIndex) {
            return SizedBox(width: itemWidth);
          }

          final category = categories[categoryIndex];
          final isSelected = selectedCategory == category['name'];

          return SizedBox(
            width: itemWidth,
            height: itemHeight,
            child: _buildCategoryChip(
              name: category['name'],
              icon: category['icon'],
              isSelected: isSelected,
              onTap: () => onCategorySelected(category['name']),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildCategoryChip({
    required String name,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Material(
      borderRadius: BorderRadius.circular(10),
      color: isSelected ? Colors.blue : Colors.white,
      elevation: isSelected ? 3 : 1,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 28,
              color: isSelected ? Colors.white : Colors.blue,
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
