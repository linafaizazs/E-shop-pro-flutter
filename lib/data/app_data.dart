import '../models/app_models.dart'; // Pastikan path ini benar sesuai folder kamu

class AppData {
  static List<CartItem> cartItems = [];
  static List<Product> favorites = [];
  static List<Order> orders = [];

  static void addToCart(Product p) {
    int index = cartItems.indexWhere((item) => item.product.id == p.id);
    if (index != -1) {
      cartItems[index].quantity++;
    } else {
      cartItems.add(CartItem(product: p));
    }
  }

  static void toggleFavorite(Product p) {
    int index = favorites.indexWhere((item) => item.id == p.id);
    if (index != -1) {
      favorites.removeAt(index);
    } else {
      favorites.add(p);
    }
  }

  static void checkout() {
    if (cartItems.isEmpty) return;

    // 1. Menghitung total harga pembayaran
    double total = cartItems.fold(
      0,
      (sum, item) => sum + (item.product.price * item.quantity),
    );

    // 2. PERBAIKAN BUG: Lakukan Deep Copy pada list item keranjang.
    // Ini memastikan data kuantitas barang di history pesanan tidak akan berubah
    // meskipun user memasukkan barang yang sama ke keranjang di kemudian hari.
    List<CartItem> clonedItems = cartItems.map((item) {
      return CartItem(product: item.product, quantity: item.quantity);
    }).toList();

    // 3. Memasukkan data ke daftar paling atas riwayat order (index 0)
    orders.insert(
      0,
      Order(
        id: 'ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
        total: total,
        date: DateTime.now(),
        items: clonedItems, // Menggunakan list yang sudah di-clone dengan aman
      ),
    );

    // 4. Bersihkan keranjang belanja setelah berhasil checkout
    cartItems.clear();
  }
}
