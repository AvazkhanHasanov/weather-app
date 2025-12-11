import '../../../../core/result.dart';
import '../entities/weather_enitites.dart';

abstract interface class IWeatherRepository {
  Future<Result<WeatherEntity>> getWeather(String cityName);
}
