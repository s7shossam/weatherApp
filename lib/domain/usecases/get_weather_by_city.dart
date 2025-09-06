import 'package:weather_clean_arch/domain/entities/weather.dart';
import 'package:weather_clean_arch/domain/repositories/i_weather_repository.dart';

class GetWeatherByCity {
  final IWeatherRepository repository;

  GetWeatherByCity(this.repository);

  Future<Weather> call(String city) async {
    return repository.getWeatherByCity(city);
  }
}
