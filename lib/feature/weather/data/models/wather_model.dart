
import '../../domain/entities/weather_enitites.dart';

class WeatherModel extends WeatherEntity {
  const WeatherModel({
    required super.id,
    required super.cityName,
    required super.description,
    required super.iconCode,
    required super.temperature,
    required super.feelsLike,
    required super.humidity,
    required super.windSpeed,
    required super.country,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final weatherList = (json['weather'] as List?) ?? [];
    final weatherInfo = weatherList.isNotEmpty ? weatherList[0] : {};

    final main = json['main'] ?? {};
    final wind = json['wind'] ?? {};
    final sys = json['sys'] ?? {};

    return WeatherModel(
      id: json['id'] ?? 0,
      cityName: json['name'] ?? '',
      description: weatherInfo['description'] ?? '',
      iconCode: weatherInfo['icon'] ?? '',
      temperature: (main['temp'] as num?)?.toDouble() ?? 0.0,
      feelsLike: (main['feels_like'] as num?)?.toDouble() ?? 0.0,
      humidity: (main['humidity'] as num?)?.toDouble() ?? 0.0,
      windSpeed: (wind['speed'] as num?)?.toDouble() ?? 0.0,
      country: sys['country'] ?? '',
    );
  }
}
