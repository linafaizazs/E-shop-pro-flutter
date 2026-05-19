import 'package:flutter/material.dart';

class Category {
  final String id;
  final String name;
  final IconData icon;
  const Category({required this.id, required this.name, required this.icon});
}

class Product {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String categoryId;
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.categoryId,
  });
}

class CartItem {
  final Product product;
  int quantity;
  CartItem({required this.product, this.quantity = 1});
}

class Order {
  final String id;
  final double total;
  final DateTime date;
  final List<CartItem> items;
  Order({
    required this.id,
    required this.total,
    required this.date,
    required this.items,
  });
}
