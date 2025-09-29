import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';

class CutsomRegsietbutton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;

  const CutsomRegsietbutton({super.key, required this.onPressed, required this.text});

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonalIcon(
      onPressed: onPressed,
      icon: const Icon(IconlyLight.login),
      label: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
