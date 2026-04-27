import 'package:flutter/material.dart';
import '../../models/food.dart';
import '../../services/food_service.dart';
import '../../routes/app_routes.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = FoodService.getCategories();

    return Scaffold(
      appBar: AppBar(title: const Text('Danh mục món ăn')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final foods = FoodService.getFoods()
              .where((food) => food.category == category)
              .toList();

          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            child: ExpansionTile(
              leading: const Icon(Icons.restaurant_menu),
              title: Text(
                category,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('${foods.length} món ăn'),
              children: foods.map((Food food) {
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      food.imageUrl,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(food.name),
                  subtitle: Text('\$${food.price.toStringAsFixed(2)}'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.detail,
                      arguments: food,
                    );
                  },
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}
