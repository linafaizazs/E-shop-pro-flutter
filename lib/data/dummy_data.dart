import 'package:flutter/material.dart';
import '../models/app_models.dart';

// 1. Kategori yang sudah diperbarui (Tanpa Home)
final List<Category> categories = [
  const Category(id: '1', name: 'Electronics', icon: Icons.smartphone),
  const Category(id: '2', name: 'Fashion', icon: Icons.checkroom),
  const Category(id: '4', name: 'Sports', icon: Icons.fitness_center),
];

// 2. Daftar Produk yang sudah disesuaikan dengan permintaanmu
final List<Product> allProducts = [
  // ==================== ELECTRONICS ====================
  const Product(
    id: 'e1',
    name: 'JBL Headphones',
    price: 1500000,
    categoryId: '1',
    imageUrl: 'assets/electronics/e1.jpg',
  ),
  const Product(
    id: 'e2',
    name: 'Flashdisk Sony',
    price: 250000,
    categoryId: '1',
    imageUrl: 'assets/electronics/e2.jpg',
  ),
  const Product(
    id: 'e3',
    name: 'Asus ROG Zephyrus 14',
    price: 28000000,
    categoryId: '1',
    imageUrl: 'assets/electronics/e3.jpg',
  ),
  const Product(
    id: 'e4',
    name: 'Samsung Galaxy S23',
    price: 12500000,
    categoryId: '1',
    imageUrl: 'assets/electronics/e4.jpg',
  ),

  // ==================== FASHION ====================
  const Product(
    id: 'f1',
    name: 'Sweater',
    price: 350000,
    categoryId: '2',
    imageUrl: 'assets/fashion/f1.jpg',
  ),
  const Product(
    id: 'f2',
    name: 'Kaos',
    price: 150000,
    categoryId: '2',
    imageUrl: 'assets/fashion/f2.jpg',
  ),
  const Product(
    id: 'f3',
    name: 'Jeans',
    price: 450000,
    categoryId: '2',
    imageUrl: 'assets/fashion/f3.jpg',
  ),
  const Product(
    id: 'f4',
    name: 'Hodie',
    price: 400000,
    categoryId: '2',
    imageUrl: 'assets/fashion/f4.jpg',
  ),

  // ==================== SPORTS ====================
  const Product(
    id: 's1',
    name: 'Basket Ball',
    price: 250000,
    categoryId: '4',
    imageUrl: 'assets/sports/s1.jpg',
  ),
  const Product(
    id: 's2',
    name: 'Badminton',
    price: 600000,
    categoryId: '4',
    imageUrl: 'assets/sports/s2.jpg',
  ),
  const Product(
    id: 's3',
    name: 'Bike',
    price: 4500000,
    categoryId: '4',
    imageUrl: 'assets/sports/s3.jpg',
  ),
  const Product(
    id: 's4',
    name: 'Sepatu Roda',
    price: 850000,
    categoryId: '4',
    imageUrl: 'assets/sports/s4.jpg',
  ),
];
