import 'package:clima_mvvm/src/data/models/weather.dart';
import 'package:clima_mvvm/src/ui/enums/status.dart';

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
