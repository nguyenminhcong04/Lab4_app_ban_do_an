import 'package:flutter/material.dart';
import '../../services/food_service.dart';
import '../../routes/app_routes.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final foods = FoodService.getFoods()
        .where((food) => food.isFeatured)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Món nổi bật')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: foods.length,
        itemBuilder: (context, index) {
          final food = foods[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network(
                  food.imageUrl,
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                food.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '${food.category} - \$${food.price.toStringAsFixed(2)}',
              ),
              trailing: const Icon(Icons.favorite, color: Colors.red),
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.detail, arguments: food);
              },
            ),
          );
        },
      ),
    );
  }
}
