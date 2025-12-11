import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/weather_enitites.dart';
import '../managers/weather_bloc.dart';
import '../managers/weather_state.dart';
import '../widgets/current_weather_display.dart';
import '../widgets/weather_app_bar.dart';
import '../widgets/weather_date_info.dart';
import '../widgets/weather_detail_grid.dart';
import 'search_page.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  @override
  void initState() {
    super.initState();
    context.read<WeatherBloc>().add(GetWeatherEvent("Tashkent"));
  }

  void _navigateToSearch() async {
    final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => const SearchPage()));
    if (result != null && result is String && mounted) {
      context.read<WeatherBloc>().add(GetWeatherEvent(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      body: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          switch (state.status) {
            case Status.loading:
              return const Center(child: CircularProgressIndicator(color: Colors.white));
            case Status.error:
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    state.errorMessage ?? "Xatolik yuz berdi",
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              );
            case Status.ok:
              if (state.weather != null) {
                return _buildWeatherContent(state.weather!);
              }
              return const SizedBox();
            case Status.idle:
              return const SizedBox();
          }
        },
      ),
    );
  }

  Widget _buildWeatherContent(WeatherEntity weather) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          WeatherAppBar(cityName: weather.cityName, country: weather.country, onMenuPressed: _navigateToSearch),
          const SizedBox(height: 20),
          const WeatherDateInfo(),
          const SizedBox(height: 40),
          CurrentWeatherDisplay(
            iconCode: weather.iconCode,
            description: weather.description,
            temperature: weather.temperature,
          ),
          const Spacer(),
          WeatherDetailGrid(
            humidity: weather.humidity,
            windSpeed: weather.windSpeed,
            feelsLike: weather.feelsLike,
          ),
        ],
      ),
    );
  }
}
