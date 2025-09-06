import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_clean_arch/presentation/providers/weather_provider.dart';
import 'package:weather_clean_arch/presentation/widgets/weather_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // If provider already loaded last city, fill it
    final provider = Provider.of<WeatherNotifier>(context, listen: false);
    if (provider.weather != null && _controller.text.isEmpty) {
      _controller.text = provider.weather!.city;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherNotifier>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Weather')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'City',
                        hintText: 'Enter city name',
                      ),
                      onSubmitted: (v) => _search(context),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () => _search(context),
                    child: const Text('Search'),
                  ),
                ],
              ),
            ),
            if (provider.state == WeatherState.loading) ...[
              const SizedBox(height: 32),
              const CircularProgressIndicator(),
            ] else if (provider.state == WeatherState.error) ...[
              const SizedBox(height: 32),
              Text(provider.errorMessage ?? 'Something went wrong'),
            ] else if (provider.state == WeatherState.loaded &&
                provider.weather != null) ...[
              WeatherCard(weather: provider.weather!),
            ] else ...[
              const SizedBox(height: 32),
              const Center(child: Text('Search for a city to see the weather')),
            ],
          ],
        ),
      ),
    );
  }

  void _search(BuildContext context) {
    final city = _controller.text.trim();
    if (city.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Please enter a city')));
      return;
    }
    Provider.of<WeatherNotifier>(context, listen: false).fetchWeather(city);
  }
}
