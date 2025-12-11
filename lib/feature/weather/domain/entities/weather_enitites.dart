import 'package:equatable/equatable.dart';

class WeatherEntity extends Equatable {
  final int id;
  final String cityName;
  final String description;
  final String iconCode;
  final double temperature;
  final double feelsLike;
  final double humidity;
  final double windSpeed;
  final String country;

  const WeatherEntity({
    required this.id,
    required this.cityName,
    required this.description,
    required this.iconCode,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.country,
  });

  @override
  List<Object?> get props => [
    id,
    cityName,
    description,
    iconCode,
    temperature,
    feelsLike,
    humidity,
    windSpeed,
    country,
  ];
}
