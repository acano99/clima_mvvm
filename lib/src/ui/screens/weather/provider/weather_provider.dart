import 'package:clima_mvvm/src/data/models/weather.dart';
import 'package:clima_mvvm/src/ui/enums/status.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../data/interfaces/weather_repository_interface.dart';
import 'weather_repository_provider.dart';

part 'weather_provider.g.dart';

// weather_uistate.dart
class WeatherUIState {
  final Status status;
  final Weather? weather;
  final String? errorMessage;

  WeatherUIState({
    this.status = Status.loading,
    this.weather,
    this.errorMessage,
  });

  WeatherUIState copyWith({
    Status? status,
    Weather? weather,
    String? errorMessage,
  }) {
    return WeatherUIState(
      status: status ?? this.status,
      weather: weather ?? this.weather,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

//weather_viewmodel.dart
@Riverpod(dependencies: [weatherRepositoryNotifier])
class WeatherNotifier extends _$WeatherNotifier {
  late WeatherRepositoryInterface _repository;
  @override
  WeatherUIState build() {
    _repository = ref.watch(weatherRepositoryProvider);
    Future.microtask(() {
      _initData();
    });

    return WeatherUIState();
  }

  Future<void> _initData() async {
    state = state.copyWith(status: Status.loading, errorMessage: null);

    try {
      final response = await _repository.getWeather(22.1492, -80.4450);
      state = state.copyWith(status: Status.success, weather: response);
    } catch (e) {
      debugPrint(e.toString());
      state = state.copyWith(status: Status.error, errorMessage: e.toString());
    }
  }
}
