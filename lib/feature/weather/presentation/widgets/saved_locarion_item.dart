import 'package:flutter/material.dart';

class SavedLocationItem extends StatelessWidget {
  final String city;
  final Function(String) onTap;

  const SavedLocationItem({
    super.key,
    required this.city,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(city),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            const Icon(Icons.history, color: Colors.white54),
            const SizedBox(width: 15),
            Text(city, style: const TextStyle(color: Colors.white, fontSize: 18)),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
          ],
        ),
      ),
    );
  }
}
