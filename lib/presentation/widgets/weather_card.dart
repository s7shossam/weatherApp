import 'package:flutter/material.dart';
import 'package:weather_clean_arch/domain/entities/weather.dart';

class WeatherCard extends StatelessWidget {
  final Weather weather;
  const WeatherCard({Key? key, required this.weather}) : super(key: key);

  String getIconUrl(String iconCode) {
    return 'http://openweathermap.org/img/wn/$iconCode@2x.png';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Image.network(
              getIconUrl(weather.iconCode),
              width: 80,
              height: 80,
              errorBuilder: (_, __, ___) => const Icon(Icons.cloud, size: 64),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    weather.city,
                    style:
                        Theme.of(context).textTheme.titleLarge, // was headline6
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${weather.temperature.toStringAsFixed(1)} °C',
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall, // was headline5
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${weather.condition} — ${weather.description}',
                    style:
                        Theme.of(context).textTheme.bodyMedium, // was bodyText2
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
