// import 'package:clima_mvvm/src/config/di/service_locator.dart';
import 'package:clima_mvvm/src/ui/screens/weather/weather_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/experimental/scope.dart';

import 'src/ui/screens/weather/provider/weather_provider.dart';

@Dependencies([WeatherNotifier])
void main() async {
  runApp(
    ProviderScope(child: const MyApp()),
  );
}

@Dependencies([WeatherNotifier])
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Weather MVVM Example',
      debugShowCheckedModeBanner: false,
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
      ),
      themeMode: ThemeMode.system,
      home: const WeatherScreen(),
    );
  }
}
