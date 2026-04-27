import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryItem({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  IconData _getIcon(String title) {
    switch (title.toLowerCase()) {
      case 'all':
        return Icons.apps;
      case 'chicken':
        return Icons.lunch_dining;
      case 'burger':
        return Icons.fastfood;
      case 'pizza':
        return Icons.local_pizza;
      case 'noodles':
        return Icons.ramen_dining;
      case 'hotdog':
        return Icons.fastfood;
      case 'soup':
        return Icons.soup_kitchen;
      default:
        return Icons.restaurant;
    }
  }

  @override
  Widget build(BuildContext context) {
    final orange = const Color(0xFFFF6B35);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 85,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? orange : Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white.withOpacity(0.25)
                    : const Color(0xFFFFEFE8),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                _getIcon(title),
                color: isSelected ? Colors.white : orange,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}