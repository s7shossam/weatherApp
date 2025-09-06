import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_clean_arch/presentation/pages/home_page.dart';
import 'package:weather_clean_arch/presentation/providers/weather_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WeatherNotifier(),
      child: MaterialApp(
        title: 'Weather Clean Arch',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: Colors.black,
          primaryColor: Colors.blue,
        ),
        home: const HomePage(),
      ),
    );
  }
}
