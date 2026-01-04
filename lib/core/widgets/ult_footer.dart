import 'package:flutter/material.dart';

class UltFooter extends StatelessWidget {
  const UltFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      color: Colors.black,
      alignment: Alignment.center,
      child: const Text(
        'UltimateTek Kiosk',
        style: TextStyle(color: Colors.white),
      ),
    );
  }
}