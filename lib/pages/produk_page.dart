import 'package:flutter/material.dart';
import '../widgets/product_card.dart';

class ProdukPage extends StatelessWidget {
  const ProdukPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("Produk Elektronik"),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.75,
          children: const [
            ProductCard(
              name: "Laptop",
              price: "Rp 7.000.000",
              imageUrl:
                  "https://images.unsplash.com/photo-1517336714731-489689fd1ca8",
            ),
            ProductCard(
              name: "Smartphone",
              price: "Rp 3.500.000",
              imageUrl:
                  "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9",
            ),
          ],
        ),
      ),
    );
  }
}