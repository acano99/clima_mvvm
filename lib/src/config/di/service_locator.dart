import 'package:clima_mvvm/src/data/interfaces/weather_repository_interface.dart';
import 'package:clima_mvvm/src/data/network/weather_repository_implement.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

final getIt = GetIt.instance;

Future<void> setupLocator() async {
  final dio = Dio(
    BaseOptions(
      baseUrl: "https://api.open-meteo.com/v1/",
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  getIt.registerSingleton<Dio>(dio);

  getIt.registerSingleton<WeatherRepositoryInterface>(
    WeatherRepositoryImplement(dio: getIt<Dio>()),
  );
}
