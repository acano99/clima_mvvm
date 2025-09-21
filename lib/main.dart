import 'package:clima_mvvm/src/config/di/service_locator.dart';
import 'package:clima_mvvm/src/data/interfaces/weather_repository_interface.dart';
import 'package:clima_mvvm/src/ui/screens/weather/weather_screen.dart';
import 'package:clima_mvvm/src/ui/screens/weather/weather_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  await setupLocator();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) =>
              WeatherViewmodel(repository: getIt<WeatherRepositoryInterface>()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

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
