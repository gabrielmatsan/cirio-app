import 'package:flutter/material.dart';

import 'pages/map_page.dart';

void main() {
  runApp(const CirioApp());
}

class CirioApp extends StatelessWidget {
  const CirioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Círio de Nazaré',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        useMaterial3: true,
      ),
      home: const MapPage(),
    );
  }
}
