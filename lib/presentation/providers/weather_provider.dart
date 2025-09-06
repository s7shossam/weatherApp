import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_clean_arch/core/failures.dart';
import 'package:weather_clean_arch/data/core/api_service.dart';
import 'package:weather_clean_arch/data/repositories/weather_repository_impl.dart';
import 'package:weather_clean_arch/domain/entities/weather.dart';
import 'package:weather_clean_arch/domain/usecases/get_weather_by_city.dart';

enum WeatherState { initial, loading, loaded, error }

class WeatherNotifier extends ChangeNotifier {
  WeatherNotifier() {
    _init();
  }

  final ApiService _apiService = ApiService();
  late final GetWeatherByCity _getWeatherByCity;
  Weather? weather;
  WeatherState state = WeatherState.initial;
  String? errorMessage;
  static const _lastCityKey = 'last_city';

  Future<void> _init() async {
    final repo = WeatherRepositoryImpl(_apiService);
    _getWeatherByCity = GetWeatherByCity(repo);
    await _loadLastCity();
  }

  Future<void> _loadLastCity() async {
    final prefs = await SharedPreferences.getInstance();
    final lastCity = prefs.getString(_lastCityKey);
    if (lastCity != null && lastCity.isNotEmpty) {
      await fetchWeather(lastCity);
    }
  }

  Future<void> fetchWeather(String city) async {
    state = WeatherState.loading;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await _getWeatherByCity.call(city);
      weather = result;
      state = WeatherState.loaded;

      // persist last searched city
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_lastCityKey, city);
    } on NotFoundFailure catch (e) {
      state = WeatherState.error;
      errorMessage = e.message;
    } on NetworkFailure catch (e) {
      state = WeatherState.error;
      errorMessage = e.message;
    } on Failure catch (e) {
      state = WeatherState.error;
      errorMessage = e.message;
    } catch (e) {
      state = WeatherState.error;
      errorMessage = 'Unexpected error: $e';
    } finally {
      notifyListeners();
    }
  }

  void clear() {
    weather = null;
    state = WeatherState.initial;
    errorMessage = null;
    notifyListeners();
  }
}
