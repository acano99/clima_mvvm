import 'package:clima_mvvm/src/data/interfaces/weather_repository_interface.dart';
import 'package:clima_mvvm/src/ui/enums/status.dart';
import 'package:clima_mvvm/src/ui/screens/weather/weather_uistate.dart';
import 'package:flutter/material.dart';

class WeatherViewmodel extends ChangeNotifier {
  WeatherUIState _uiState = WeatherUIState();
  final WeatherRepositoryInterface _repository;

  WeatherViewmodel({required WeatherRepositoryInterface repository})
    : _repository = repository,
      super() {
    _initData();
  }

  WeatherUIState get uiState => _uiState;

  Future<void> _initData() async {
    _uiState = _uiState.copyWith(status: Status.loading, errorMessage: null);
    notifyListeners();
    try {
      final response = await _repository.getWeather(22.1492, -80.4450);
      _uiState = _uiState.copyWith(status: Status.success, weather: response);
      notifyListeners();
    } catch (e) {
      debugPrint(e.toString());
      _uiState = _uiState.copyWith(
        status: Status.error,
        errorMessage: e.toString(),
      );
      notifyListeners();
    }
  }
}
