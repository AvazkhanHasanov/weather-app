import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/single_child_widget.dart';

import '../feature/weather/data/data_sources/weather_data_source.dart';
import '../feature/weather/data/repostiories/weater_repository_impl.dart';
import '../feature/weather/domain/repositories/weather_repsitory.dart';
import '../feature/weather/domain/use_cases/get_weather_use_case.dart';
import '../feature/weather/presentation/managers/weather_bloc.dart';
import 'client.dart';

final providers = <SingleChildWidget>[
  RepositoryProvider(create: (context) => ApiClient()),
  RepositoryProvider<IWeatherDataSource>(create: (context) => WeatherDataSource(client: context.read())),
  RepositoryProvider<IWeatherRepository>(create: (context) => WeatherRepository(dataSource: context.read())),
  RepositoryProvider(create: (context) => GetWeatherUseCase(repository: context.read())),
];

final blocProviders = <SingleChildWidget>[
  BlocProvider(create: (context) => WeatherBloc(context.read<GetWeatherUseCase>())),
];
