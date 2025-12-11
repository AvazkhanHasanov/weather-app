import 'package:flutter/material.dart';
import 'package:weather_app/feature/weather/presentation/widgets/detail_item.dart';

class WeatherDetailGrid extends StatelessWidget {
  final double humidity;
  final double windSpeed;
  final double feelsLike;

  const WeatherDetailGrid({
    super.key,
    required this.humidity,
    required this.windSpeed,
    required this.feelsLike,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 30),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          DetailItem(icon: Icons.water_drop, label: "HUMIDITY", value: "${humidity.toInt()}%"),
          DetailItem(icon: Icons.air, label: "WIND", value: "$windSpeed m/s"),
          DetailItem(icon: Icons.thermostat, label: "FEELS LIKE", value: "${feelsLike.toInt()}°"),
        ],
      ),
    );
  }


}
