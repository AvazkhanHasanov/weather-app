import '../../../../core/result.dart';

import '../../domain/entities/weather_enitites.dart';
import '../../domain/repositories/weather_repsitory.dart';
import '../data_sources/weather_data_source.dart';

class WeatherRepository implements IWeatherRepository {
  final IWeatherDataSource _dataSource;

  WeatherRepository({required IWeatherDataSource dataSource})
    : _dataSource = dataSource;

  @override
  Future<Result<WeatherEntity>> getWeather(String cityName) async {
    final response = await _dataSource.getWeather(cityName);
    return response.fold(
      (error) => Result.error(error),
      (model) => Result.ok(model),
    );
  }
}
