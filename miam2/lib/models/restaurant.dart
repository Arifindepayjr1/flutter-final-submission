import 'restaurant_type.dart';

class Restaurant {
  int rating;
  final String name;
  final String address;
  final RestaurantType type;
  final List<String> comments;

  Restaurant({
    required this.rating,
    required this.name,
    required this.address,
    required this.type,
    required this.comments,
  });
}
