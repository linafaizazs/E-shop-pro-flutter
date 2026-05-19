import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../data/app_data.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onUpdate;

  const ProductCard({super.key, required this.product, required this.onUpdate});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // BAGIAN GAMBAR (Sudah dibersihkan dari Stack dan Ikon Favorit)
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(15),
              ),
              child: Image.asset(
                product.imageUrl, // Menggunakan Image.asset untuk foto lokal
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
                // Error builder tetap ada untuk berjaga-jaga jika path salah
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.blue[50],
                  width: double.infinity,
                  child: const Icon(
                    Icons.broken_image,
                    color: Colors.blue,
                    size: 40,
                  ),
                ),
              ),
            ),
          ),

          // BAGIAN DETAIL PRODUK (Nama, Harga, Button)
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  "Rp ${product.price.toStringAsFixed(0)}",
                  style: TextStyle(
                    color: Colors.blue[700],
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  height: 35,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[400],
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      AppData.addToCart(product);
                      onUpdate(); // Memperbarui badge di BottomNavigationBar

                      // Menampilkan notifikasi kecil saat barang ditambah
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "${product.name} ditambah ke keranjang",
                          ),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    child: const Text(
                      "Add to Cart",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
