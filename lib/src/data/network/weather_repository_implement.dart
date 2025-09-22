import 'package:clima_mvvm/src/data/interfaces/weather_repository_interface.dart';
import 'package:clima_mvvm/src/data/models/weather.dart';
import 'package:dio/dio.dart';

class WeatherRepositoryImplement extends WeatherRepositoryInterface {
  final Dio _dio;

  WeatherRepositoryImplement({required Dio dio}) : _dio = dio;

  @override
  Future<Weather> getWeather(double lat, double lon) async {
    final response = await _dio.get(
      "forecast",
      queryParameters: {
        "latitude": lat,
        "longitude": lon,
        "current_weather": true,
      },
    );
    final data = response.data;
    return Weather.fromJson(data);
  }
}
