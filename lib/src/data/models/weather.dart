import 'package:clima_mvvm/src/data/models/current_weather.dart';

class Weather {
  final double latitude;
  final double longitude;
  final CurrentWeather currentWeather;

  Weather({
    required this.latitude,
    required this.longitude,
    required this.currentWeather,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      latitude: (json["latitude"] as num).toDouble(),
      longitude: (json["longitude"] as num).toDouble(),
      currentWeather: CurrentWeather.fromJson(json["current_weather"]),
    );
  }
}
