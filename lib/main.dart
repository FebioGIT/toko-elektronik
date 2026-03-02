import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const ElectroStoreApp());
}

class ElectroStoreApp extends StatelessWidget {
  const ElectroStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Electro Store',
     theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: HomePage(),
    );
  }
}
