import 'package:clima_mvvm/src/ui/enums/status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/experimental/scope.dart';

import 'provider/weather_provider.dart';


@Dependencies([WeatherNotifier])
class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final uiState = context.watch<WeatherViewmodel>().uiState;
    final uiState = ref.watch(weatherProvider);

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
