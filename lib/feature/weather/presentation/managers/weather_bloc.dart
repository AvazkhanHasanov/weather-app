import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/use_cases/get_weather_use_case.dart';
import 'weather_state.dart';

part 'weather_event.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final GetWeatherUseCase getWeatherUseCase;

  WeatherBloc(this.getWeatherUseCase) : super(WeatherState.initial()) {
    on<GetWeatherEvent>(_onGetWeather);
  }

  Future<void> _onGetWeather(GetWeatherEvent event, Emitter<WeatherState> emit) async {
    emit(state.copyWith(status: Status.loading));
    final result = await getWeatherUseCase.call(event.cityName);
    result.fold(
      (error) => emit(state.copyWith(status: Status.error, errorMessage: error.toString())),
      (value) => emit(state.copyWith(status: Status.ok, weather: value)),
    );
  }
}
