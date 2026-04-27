import '../models/food.dart';

class FoodService {
  static List<Food> getFoods() {
    return const [
      Food(
        id: '1',
        name: 'Special Beef Pizza',
        category: 'Pizza',
        imageUrl:
            'https://images.unsplash.com/photo-1513104890138-7c749659a591?q=80&w=1200&auto=format&fit=crop',
        price: 12.50,
        rating: 4.9,
        deliveryTime: '25-30 min',
        description:
            'Special Beef Pizza is made from premium beef, delicious cheese, tomato sauce and fresh vegetables.',
        calories: 250,
        isFeatured: true,
      ),
      Food(
        id: '2',
        name: 'Burger Stories',
        category: 'Burger',
        imageUrl:
            'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?q=80&w=1200&auto=format&fit=crop',
        price: 9.50,
        rating: 4.9,
        deliveryTime: '20-25 min',
        description:
            'Juicy grilled beef burger with fresh lettuce, cheese, pickles and signature sauce.',
        calories: 310,
        isFeatured: true,
      ),
      Food(
        id: '3',
        name: 'Chicken Noodles',
        category: 'Noodles',
        imageUrl:
            'https://images.unsplash.com/photo-1612929633738-8fe44f7ec841?q=80&w=1200&auto=format&fit=crop',
        price: 8.50,
        rating: 4.8,
        deliveryTime: '15-20 min',
        description:
            'Soft noodles mixed with chicken, vegetables and rich savory broth.',
        calories: 280,
        isFeatured: false,
      ),
      Food(
        id: '4',
        name: 'Big Hotdog',
        category: 'Hotdog',
        imageUrl:
            'https://images.unsplash.com/photo-1619740455993-9e612b1af08a?w=800',
        price: 6.50,
        rating: 4.7,
        deliveryTime: '10-15 min',
        description:
            'Classic hotdog with soft bread, sausage and flavorful toppings.',
        calories: 210,
        isFeatured: false,
      ),
      Food(
        id: '5',
        name: 'Chicken Burger',
        category: 'Burger',
        imageUrl:
            'https://images.unsplash.com/photo-1571091718767-18b5b1457add?q=80&w=1200&auto=format&fit=crop',
        price: 10.20,
        rating: 4.8,
        deliveryTime: '20-25 min',
        description:
            'Crispy chicken burger with mayonnaise, cheese and fresh vegetables.',
        calories: 295,
        isFeatured: true,
      ),
      Food(
        id: '6',
        name: 'Thai Soup',
        category: 'Soup',
        imageUrl:
            'https://images.unsplash.com/photo-1547592180-85f173990554?q=80&w=1200&auto=format&fit=crop',
        price: 9.90,
        rating: 4.6,
        deliveryTime: '18-22 min',
        description:
            'Hot Thai soup with rich flavor, herbs and fresh ingredients.',
        calories: 180,
        isFeatured: false,
      ),
    ];
  }

  static List<String> getCategories() {
    return ['Chicken', 'Burger', 'Pizza', 'Noodles', 'Hotdog', 'Soup'];
  }
}
