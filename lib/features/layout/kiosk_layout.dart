import 'package:flutter/material.dart';
import 'package:resturant_kisok/core/widgets/ult_footer.dart';
import 'package:resturant_kisok/core/widgets/ult_header.dart';
import 'package:resturant_kisok/core/widgets/ult_sidebar.dart';
import 'package:resturant_kisok/features/products/ui/product_grid.dart';

class KioskLayout extends StatelessWidget {
  const KioskLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const UltHeader(),
          Expanded(
            child: Row(
              children: const [
                UltSidebar(),
                Expanded(child: ProductGrid()),
              ],
            ),
          ),
          const UltFooter(),
        ],
      ),
    );
  }
}
