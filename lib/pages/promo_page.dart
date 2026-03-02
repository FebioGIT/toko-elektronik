import 'package:flutter/material.dart';

class PromoPage extends StatelessWidget {
  const PromoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Promo Spesial")),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.network(
              "https://images.unsplash.com/photo-1498049794561-7780e7231661",
              width: 300,
              height: 200,
              fit: BoxFit.cover,
            ),
            Container(
              width: 300,
              height: 200,
              color: Colors.black.withOpacity(0.5),
            ),
            const Text(
              "DISKON 20%",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}