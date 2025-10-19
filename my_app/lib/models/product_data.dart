import 'package:flutter/material.dart';

class ProductData {
  final String name;
  final String serial;
  final double price;
  final String category;

  ProductData({
    required this.name,
    required this.serial,
    required this.price,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'serial': serial,
      'price': price,
      'category': category,
    };
  }

  factory ProductData.fromControllers({
    required TextEditingController nameCtrl,
    required TextEditingController serialCtrl,
    required TextEditingController priceCtrl,
    required String category,
  }) {
    return ProductData(
      name: nameCtrl.text.trim(),
      serial: serialCtrl.text.trim(),
      price: double.tryParse(priceCtrl.text.trim()) ?? 0,
      category: category,
    );
  }
}
