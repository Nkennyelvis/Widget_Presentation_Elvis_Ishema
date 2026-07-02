import 'package:flutter/material.dart';

/// Simple data model representing the car's current configuration.
/// Keeping this separate from the UI is good practice even in a small project.
class CarConfig {
  Color bodyColor;
  String colorName;
  String rimStyle;
  double trimQuality; // 0.0 - 1.0, controls interior "quality" slider

  CarConfig({
    required this.bodyColor,
    required this.colorName,
    required this.rimStyle,
    required this.trimQuality,
  });

  // Base price + add-ons based on choices
  double get totalPrice {
    double price = 25000; // base price

    if (rimStyle == 'Sport') price += 1200;
    if (rimStyle == 'Off-Road') price += 1800;

    price += trimQuality * 5000; // up to +5000 for max trim quality

    return price;
  }

  String get trimLabel {
    if (trimQuality < 0.34) return 'Standard Cloth';
    if (trimQuality < 0.67) return 'Premium Fabric';
    return 'Full Leather';
  }
}
