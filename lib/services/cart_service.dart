import '../models/cart_item.dart';
import '../models/food.dart';

class CartService {
  static final List<CartItem> _items = [];

  static List<CartItem> get items => _items;

  static void addToCart(Food food) {
    final index = _items.indexWhere((item) => item.food.id == food.id);

    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(food: food, quantity: 1));
    }
  }

  static void increaseQuantity(String foodId) {
    final index = _items.indexWhere((item) => item.food.id == foodId);
    if (index != -1) {
      _items[index].quantity++;
    }
  }

  static void decreaseQuantity(String foodId) {
    final index = _items.indexWhere((item) => item.food.id == foodId);
    if (index != -1) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
    }
  }

  static void removeItem(String foodId) {
    _items.removeWhere((item) => item.food.id == foodId);
  }

  static double get subtotal {
    return _items.fold(0, (sum, item) => sum + item.totalPrice);
  }

  static double get deliveryFee {
    if (_items.isEmpty) return 0;
    return 3.0;
  }

  static double get total {
    return subtotal + deliveryFee;
  }

  static int get totalItems {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  static bool get isEmpty => _items.isEmpty;

  static void clearCart() {
    _items.clear();
  }
}