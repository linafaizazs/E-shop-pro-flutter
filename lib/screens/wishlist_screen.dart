import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../widgets/product_card.dart';

class WishlistScreen extends StatelessWidget {
  final VoidCallback onRefresh;
  const WishlistScreen({super.key, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Wishlist")),
      body: AppData.favorites.isEmpty
          ? const Center(child: Text("No favorite items yet."))
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.72,
              ),
              itemCount: AppData.favorites.length,
              itemBuilder: (c, i) => ProductCard(
                product: AppData.favorites[i],
                onUpdate: onRefresh,
              ),
            ),
    );
  }
}
