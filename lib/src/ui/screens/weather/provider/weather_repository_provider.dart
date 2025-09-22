import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../data/interfaces/weather_repository_interface.dart';
import '../../../../data/network/weather_repository_implement.dart';

part 'weather_repository_provider.g.dart';

@Riverpod(dependencies: [])
Dio dioNotifier(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: "https://api.open-meteo.com/v1/",
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
  return dio;
}

@Riverpod(dependencies: [dioNotifier])
WeatherRepositoryInterface weatherRepositoryNotifier(Ref ref) {
  final dio = ref.watch(dioProvider);
  return WeatherRepositoryImplement(dio: dio);
}
