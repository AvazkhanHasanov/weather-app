import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WeatherDateInfo extends StatelessWidget {
  const WeatherDateInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return Column(
      children: [
        Text(
          DateFormat('MMMM d').format(now),
          style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w400),
        ),
        Text(
          "Updated as of ${DateFormat('h:mm a').format(now)}",
          style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 12),
        ),
      ],
    );
  }
}
