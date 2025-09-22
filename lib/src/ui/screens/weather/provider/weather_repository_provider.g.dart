// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dioNotifier)
const dioProvider = DioNotifierProvider._();

final class DioNotifierProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  const DioNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[],
        $allTransitiveDependencies: const <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$dioNotifierHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dioNotifier(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioNotifierHash() => r'74ca478b43e9b07c16ab7974c4c99a3369f98100';

@ProviderFor(weatherRepositoryNotifier)
const weatherRepositoryProvider = WeatherRepositoryNotifierProvider._();

final class WeatherRepositoryNotifierProvider
    extends
        $FunctionalProvider<
          WeatherRepositoryInterface,
          WeatherRepositoryInterface,
          WeatherRepositoryInterface
        >
    with $Provider<WeatherRepositoryInterface> {
  const WeatherRepositoryNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weatherRepositoryProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[dioProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          WeatherRepositoryNotifierProvider.$allTransitiveDependencies0,
        ],
      );

  static const $allTransitiveDependencies0 = dioProvider;

  @override
  String debugGetCreateSourceHash() => _$weatherRepositoryNotifierHash();

  @$internal
  @override
  $ProviderElement<WeatherRepositoryInterface> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WeatherRepositoryInterface create(Ref ref) {
    return weatherRepositoryNotifier(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WeatherRepositoryInterface value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WeatherRepositoryInterface>(value),
    );
  }
}

String _$weatherRepositoryNotifierHash() =>
    r'05ce52db6eb0ec0e84ccc96abf9337026a51f6ba';
