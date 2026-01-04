import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'features/layout/kiosk_layout.dart';
import 'features/cart/provider/cart_provider.dart';
import 'features/products/provider/product_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UltimateTek Kiosk',
      debugShowCheckedModeBanner: false,
      home: const KioskLayout(),
    );
  }
}
