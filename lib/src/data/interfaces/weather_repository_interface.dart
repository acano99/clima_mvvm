import 'package:clima_mvvm/src/data/models/weather.dart';

abstract class WeatherRepositoryInterface {
  Future<Weather> getWeather(double lat, double lon);
}
