class Food {
  final String id;
  final String name;
  final String category;
  final String imageUrl;
  final double price;
  final double rating;
  final String deliveryTime;
  final String description;
  final int calories;
  final bool isFeatured;

  const Food({
    required this.id,
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.price,
    required this.rating,
    required this.deliveryTime,
    required this.description,
    required this.calories,
    required this.isFeatured,
  });
}