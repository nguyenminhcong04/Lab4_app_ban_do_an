import 'package:flutter/material.dart';
import '../features/cart/cart_screen.dart';
import '../features/detail/detail_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/restaurant/restaurant_screen.dart';
import '../features/search/search_screen.dart';
import '../main_screen.dart';
import '../models/food.dart';

class AppRoutes {
  static const String home = '/';
  static const String detail = '/detail';
  static const String restaurant = '/restaurant';
  static const String cart = '/cart';
  static const String profile = '/profile';
  static const String search = '/search';

  static Map<String, WidgetBuilder> get routes => {
        home: (context) => const MainScreen(),
        cart: (context) => const CartScreen(),
        profile: (context) => const ProfileScreen(),
        search: (context) => const SearchScreen(),
        restaurant: (context) => const RestaurantScreen(),
      };

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case detail:
        final food = settings.arguments as Food;
        return MaterialPageRoute(
          builder: (_) => DetailScreen(food: food),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const MainScreen(),
        );
    }
  }
}