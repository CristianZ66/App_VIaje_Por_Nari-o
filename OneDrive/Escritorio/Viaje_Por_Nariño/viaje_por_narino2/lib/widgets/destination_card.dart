import 'package:flutter/material.dart';

class DestinationCard extends StatelessWidget {
  final String title;
  final String image;
  final VoidCallback? onTap;
  const DestinationCard({super.key, required this.title, required this.image, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
        ),
        alignment: Alignment.bottomLeft,
        padding: const EdgeInsets.all(8),
        child: Text(title, style: const TextStyle(color: Color.fromARGB(255, 255, 255, 255), fontWeight: FontWeight.bold, shadows: [Shadow(blurRadius: 4)])),
      ),
    );
  }
}
