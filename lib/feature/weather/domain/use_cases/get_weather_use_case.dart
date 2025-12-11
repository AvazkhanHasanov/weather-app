import '../../../../core/result.dart';
import '../entities/weather_enitites.dart';
import '../repositories/weather_repsitory.dart';

class GetWeatherUseCase {
  final IWeatherRepository _repository;

  GetWeatherUseCase({required IWeatherRepository repository}) : _repository = repository;

  Future<Result<WeatherEntity>> call(String cityName) async {
    return await _repository.getWeather(cityName);
  }
}
