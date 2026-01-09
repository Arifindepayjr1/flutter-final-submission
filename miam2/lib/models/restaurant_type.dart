import 'package:flutter/material.dart';

enum RestaurantType {
  streetfood(color: Colors.yellow),
  french(color: Colors.blue),
  italian(color: Colors.green),
  mexican(color: Colors.red),
  khmer(color: Colors.cyan);

  final Color color;

  const RestaurantType({required this.color});
}
