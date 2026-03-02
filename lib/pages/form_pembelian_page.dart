import 'package:flutter/material.dart';

class FormPembelianPage extends StatelessWidget {
  final String name;
  final String price;

  const FormPembelianPage({
    super.key,
    required this.name,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Form Pembelian")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Produk: $name"),
            Text("Harga: $price"),
            const SizedBox(height: 20),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Nama Pembeli",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text("Konfirmasi"),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Pembelian Berhasil"),
                    content: Text(
                      "Terima kasih ${controller.text} sudah membeli $name",
                    ),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}