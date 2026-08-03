import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  final IconData icons;

  const CustomButton({
    super.key,
    required this.title,
    required this.onPressed,
    required this.icons,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Icon(icons), const SizedBox(width: 8), Text(title)],
      ),
    );
  }
}
