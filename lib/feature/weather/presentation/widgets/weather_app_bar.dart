import 'package:flutter/material.dart';

class WeatherAppBar extends StatelessWidget {
  final String cityName;
  final String country;
  final VoidCallback onMenuPressed;

  const WeatherAppBar({
    super.key,
    required this.cityName,
    required this.country,
    required this.onMenuPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.location_on, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                "$cityName, $country",
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: onMenuPressed,
          ),
        ],
      ),
    );
  }
}
