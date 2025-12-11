import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/weather_enitites.dart';

part 'weather_state.freezed.dart';

enum Status { idle, loading, error, ok }

@freezed
abstract class WeatherState with _$WeatherState {
  const factory WeatherState({
    required Status status,
    required WeatherEntity? weather,
    String? errorMessage,
  }) = _WeatherState;

  factory WeatherState.initial() => const WeatherState(status: Status.idle, weather: null, errorMessage: null);
}
