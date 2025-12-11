import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CurrentWeatherDisplay extends StatelessWidget {
  final String iconCode;
  final String description;
  final double temperature;

  const CurrentWeatherDisplay({
    super.key,
    required this.iconCode,
    required this.description,
    required this.temperature,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.network(
          "https://openweathermap.org/img/wn/$iconCode@4x.png",
          width: 150,
          height: 150,
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.error, color: Colors.white, size: 80),
        ),
        Text(
          toBeginningOfSentenceCase(description) ?? "",
          style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold),
        ),
        Text(
          "${temperature.toInt()}°C",
          style: const TextStyle(color: Colors.white, fontSize: 80, fontWeight: FontWeight.w300),
        ),
      ],
    );
  }
}
