import '../../../../core/client.dart';
import '../../../../core/result.dart';
import '../models/wather_model.dart';

abstract class IWeatherDataSource {
  Future<Result<WeatherModel>> getWeather(String cityName);
}

class WeatherDataSource implements IWeatherDataSource {
  final ApiClient _client;

  static const String _apiKey = "37457ba57cff3a87973044a1e1e4cb9a";
  static const String _baseUrl =
      "https://api.openweathermap.org/data/2.5/weather";

  WeatherDataSource({required ApiClient client}) : _client = client;

  @override
  Future<Result<WeatherModel>> getWeather(String cityName) async {
    final result = await _client.get<Map<String, dynamic>>(
      _baseUrl,
      queryParams: {'q': cityName, 'appid': _apiKey, 'units': 'metric'},
    );

    return result.fold((error) => Result.error(error), (data) {
      final model = WeatherModel.fromJson(data);
      return Result.ok(model);
    });
  }
}
