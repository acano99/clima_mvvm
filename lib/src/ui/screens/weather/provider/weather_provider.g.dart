// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WeatherNotifier)
const weatherProvider = WeatherNotifierProvider._();

final class WeatherNotifierProvider
    extends $NotifierProvider<WeatherNotifier, WeatherUIState> {
  const WeatherNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weatherProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[weatherRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          WeatherNotifierProvider.$allTransitiveDependencies0,
          WeatherNotifierProvider.$allTransitiveDependencies1,
        ],
      );

  static const $allTransitiveDependencies0 = weatherRepositoryProvider;
  static const $allTransitiveDependencies1 =
      WeatherRepositoryNotifierProvider.$allTransitiveDependencies0;

  @override
  String debugGetCreateSourceHash() => _$weatherNotifierHash();

  @$internal
  @override
  WeatherNotifier create() => WeatherNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WeatherUIState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WeatherUIState>(value),
    );
  }
}

String _$weatherNotifierHash() => r'16d5a158f4a1d5727d079aecc659ab729a6647b5';

abstract class _$WeatherNotifier extends $Notifier<WeatherUIState> {
  WeatherUIState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<WeatherUIState, WeatherUIState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WeatherUIState, WeatherUIState>,
              WeatherUIState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
