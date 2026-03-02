import 'package:flutter/material.dart';
import 'form_pembelian_page.dart';

class DetailProdukPage extends StatelessWidget {
  final String name;
  final String price;
  final String imageUrl;

  const DetailProdukPage({
    super.key,
    required this.name,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Produk")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.network(imageUrl, height: 150),
            const SizedBox(height: 20),
            Text(name, style: const TextStyle(fontSize: 22)),
            Text(price, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.payment),
                label: const Text("Beli"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FormPembelianPage(
                        name: name,
                        price: price,
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}