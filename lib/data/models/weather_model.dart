import 'package:weather_clean_arch/domain/entities/weather.dart';

class WeatherModel extends Weather {
  WeatherModel({
    required String city,
    required double temperature,
    required String condition,
    required String description,
    required String iconCode,
  }) : super(
          city: city,
          temperature: temperature,
          condition: condition,
          description: description,
          iconCode: iconCode,
        );

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final cityName = json['name'] as String? ?? '';
    final main = json['main'] as Map<String, dynamic>? ?? {};
    final weatherList = json['weather'] as List<dynamic>? ?? [];
    final weather = weatherList.isNotEmpty
        ? weatherList[0] as Map<String, dynamic>
        : <String, dynamic>{};

    final temp = (main['temp'] is num) ? (main['temp'] as num).toDouble() : 0.0;
    final condition = weather['main'] as String? ?? '';
    final description = weather['description'] as String? ?? '';
    final iconCode = weather['icon'] as String? ?? '';

    return WeatherModel(
      city: cityName,
      temperature: temp,
      condition: condition,
      description: description,
      iconCode: iconCode,
    );
  }
}
