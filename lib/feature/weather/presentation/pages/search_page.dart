import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/feature/weather/presentation/widgets/search_error.dart';

import '../managers/weather_bloc.dart';
import '../managers/weather_state.dart';
import '../widgets/saved_locarion_item.dart';
import '../widgets/search_app_bar.dart';
import '../widgets/search_result_card.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  List<String> _savedLocations = [];
  bool _isSearching = false;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _loadSavedLocations();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadSavedLocations() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedLocations = prefs.getStringList('saved_locations') ?? [];
    });
  }

  Future<void> _saveAndPop(String cityName) async {
    final cleanName = cityName.trim();

    if (mounted) {
      Navigator.pop(context, cleanName);
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> currentLocations = prefs.getStringList('saved_locations') ?? [];

      if (currentLocations.contains(cleanName)) {
        currentLocations.remove(cleanName);
      }
      currentLocations.insert(0, cleanName);

      if (currentLocations.length > 3) {
        currentLocations = currentLocations.sublist(0, 3);
      }
      await prefs.setStringList('saved_locations', currentLocations);
    } catch (e) {
      debugPrint("Error saving location: $e");
    }
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 600), () {
      final cleanQuery = query.trim();

      if (cleanQuery.isNotEmpty) {
        context.read<WeatherBloc>().add(GetWeatherEvent(cleanQuery));
        setState(() => _isSearching = true);
      } else {
        setState(() => _isSearching = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2C1C5C),
      appBar: SearchAppBar(
        controller: _searchController,
        onBackTap: () => Navigator.pop(context),
        onSearchChanged: _onSearchChanged,
        onSearchTap: () => _onSearchChanged(_searchController.text.trim()),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            if (_isSearching)
              Expanded(
                child: BlocBuilder<WeatherBloc, WeatherState>(
                  builder: (context, state) {
                    if (state.status == Status.loading) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    } else if (state.status == Status.error) {
                      return Center(child: SearchError());
                    } else if (state.status == Status.ok && state.weather != null) {
                      return Column(
                        spacing: 10,
                        children: [
                          const Align(
                            alignment: Alignment.centerLeft,
                            child: Text("Search Result", style: TextStyle(color: Colors.white70)),
                          ),

                          SearchResultCard(weather: state.weather!, onTap: _saveAndPop),
                        ],
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              )
            else
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Saved Locations",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 15),
                    Expanded(
                      child: _savedLocations.isEmpty
                          ? Center(
                              child: Text(
                                "No saved locations",
                                style: TextStyle(color: Colors.white.withAlpha((255 / 2).toInt())),
                              ),
                            )
                          : ListView.builder(
                              itemCount: _savedLocations.length,
                              itemBuilder: (context, index) {
                                return SavedLocationItem(city: _savedLocations[index], onTap: _saveAndPop);
                              },
                            ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
