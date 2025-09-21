class CurrentWeather {
  final double temperature;
  final double windspeed;
  final double winddirection;
  final int weathercode;
  final DateTime time;

  CurrentWeather({
    required this.temperature,
    required this.windspeed,
    required this.winddirection,
    required this.weathercode,
    required this.time,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    return CurrentWeather(
      temperature: (json["temperature"] as num).toDouble(),
      windspeed: (json["windspeed"] as num).toDouble(),
      winddirection: (json["winddirection"] as num).toDouble(),
      weathercode: json["weathercode"] as int,
      time: DateTime.parse(json["time"]),
    );
  }
}