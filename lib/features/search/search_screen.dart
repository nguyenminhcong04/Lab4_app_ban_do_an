import 'package:flutter/material.dart';
import '../../services/food_service.dart';
import '../../widgets/food_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String keyword = '';

  @override
  Widget build(BuildContext context) {
    final foods = FoodService.getFoods()
        .where((food) =>
            food.name.toLowerCase().contains(keyword.toLowerCase()) ||
            food.category.toLowerCase().contains(keyword.toLowerCase()))
        .toList();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    keyword = value;
                  });
                },
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  icon: Icon(Icons.search),
                  hintText: 'Search food...',
                ),
              ),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: foods.isEmpty
                  ? const Center(
                      child: Text(
                        'No food found',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: foods.length,
                      itemBuilder: (context, index) {
                        return FoodCard(food: foods[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}