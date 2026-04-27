import 'package:flutter/material.dart';
import '../../models/food.dart';
import '../../services/food_service.dart';
import '../../widgets/category_item.dart';
import '../../widgets/food_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = FoodService.getCategories();
  final List<Food> allFoods = FoodService.getFoods();

  String selectedCategory = 'All';

  List<Food> get filteredFoods {
    if (selectedCategory == 'All') return allFoods;
    return allFoods.where((food) => food.category == selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    final displayCategories = ['All', ...categories];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 18),
            _buildSearchBar(),
            const SizedBox(height: 20),
            _buildTitleRow('Categories', 'See all'),
            const SizedBox(height: 12),
            SizedBox(
              height: 98,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: displayCategories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final title = displayCategories[index];
                  return CategoryItem(
                    title: title,
                    isSelected: selectedCategory == title,
                    onTap: () {
                      setState(() {
                        selectedCategory = title;
                      });
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            _buildPromoBanner(),
            const SizedBox(height: 22),
            _buildTitleRow('Top Restaurants', 'See all'),
            const SizedBox(height: 12),
            ...filteredFoods.map((food) => FoodCard(food: food)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Location',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                ),
              ),
              SizedBox(height: 4),
              Text(
                '3892 Glen Thomas Drive, NY',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.notifications_none_rounded),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 54,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: Colors.black45),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Search foods, groceries',
                    style: TextStyle(
                      color: Colors.black45,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: const Color(0xFFFF6B35),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(Icons.tune, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildTitleRow(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          action,
          style: const TextStyle(
            color: Color(0xFFFF6B35),
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF3A1E18),
            Color(0xFFB85A26),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          const Positioned(
            left: 18,
            top: 18,
            bottom: 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Get\n25% OFF',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 28,
                    height: 1.1,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'On Beef Pizza',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: -8,
            top: 10,
            bottom: 10,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.network(
                allFoods.first.imageUrl,
                width: 185,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}