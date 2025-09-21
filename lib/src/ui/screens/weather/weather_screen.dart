import 'package:clima_mvvm/src/ui/enums/status.dart';
import 'package:clima_mvvm/src/ui/screens/weather/weather_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uiState = context.watch<WeatherViewmodel>().uiState;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: switch (uiState.status) {
        Status.loading => Center(child: CircularProgressIndicator()),
        Status.error => Center(
          child: Text(uiState.errorMessage ?? 'Error desconocido.'),
        ),
        Status.success => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Temperatura:'),
              Text(
                '${uiState.weather?.currentWeather.temperature} °C',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 42,
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
      },
    );
  }
}
