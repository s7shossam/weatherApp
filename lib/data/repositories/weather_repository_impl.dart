import 'package:dio/dio.dart';
import 'package:weather_clean_arch/core/failures.dart';
import 'package:weather_clean_arch/data/core/api_service.dart';
import 'package:weather_clean_arch/data/models/weather_model.dart';
import 'package:weather_clean_arch/domain/entities/weather.dart';
import 'package:weather_clean_arch/domain/repositories/i_weather_repository.dart';

class WeatherRepositoryImpl implements IWeatherRepository {
  final ApiService _apiService;

  WeatherRepositoryImpl(this._apiService);

  @override
  Future<Weather> getWeatherByCity(String city) async {
    try {
      final Response res = await _apiService.getCurrentWeather(city);
      if (res.statusCode == 200) {
        return WeatherModel.fromJson(res.data);
      } else {
        throw UnknownFailure('Unexpected response: ${res.statusCode}');
      }
    } on Failure catch (f) {
      throw f; // rethrow domain-friendly failures
    } catch (e) {
      throw UnknownFailure(e.toString());
    }
  }
}
