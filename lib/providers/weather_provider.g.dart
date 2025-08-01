// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$weatherRepositoryHash() => r'1c116de491c80c20bb0fb3de99163faee42b6894';

/// See also [weatherRepository].
@ProviderFor(weatherRepository)
final weatherRepositoryProvider =
    AutoDisposeProvider<WeatherRepository>.internal(
      weatherRepository,
      name: r'weatherRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$weatherRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef WeatherRepositoryRef = AutoDisposeProviderRef<WeatherRepository>;
String _$currentWeatherHash() => r'6c1b24c0cf189312349decaacbe47155132ce74d';

/// See also [currentWeather].
@ProviderFor(currentWeather)
final currentWeatherProvider =
    AutoDisposeFutureProvider<WeatherResponse>.internal(
      currentWeather,
      name: r'currentWeatherProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$currentWeatherHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CurrentWeatherRef = AutoDisposeFutureProviderRef<WeatherResponse>;
String _$weatherForecastHash() => r'c1a02e4719d506363bc0afa084b571512a1362b7';

/// See also [weatherForecast].
@ProviderFor(weatherForecast)
final weatherForecastProvider =
    AutoDisposeFutureProvider<ForecastResponse>.internal(
      weatherForecast,
      name: r'weatherForecastProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$weatherForecastHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef WeatherForecastRef = AutoDisposeFutureProviderRef<ForecastResponse>;
String _$formattedCurrentWeatherHash() =>
    r'97618f9388f7db788f7c6a17d7f0f751612e3818';

/// See also [formattedCurrentWeather].
@ProviderFor(formattedCurrentWeather)
final formattedCurrentWeatherProvider =
    AutoDisposeProvider<AsyncValue<FormattedWeatherData>>.internal(
      formattedCurrentWeather,
      name: r'formattedCurrentWeatherProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$formattedCurrentWeatherHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FormattedCurrentWeatherRef =
    AutoDisposeProviderRef<AsyncValue<FormattedWeatherData>>;
String _$formattedForecastHash() => r'f6a20ef1646658f85c2c07869353a08e2382efbb';

/// See also [formattedForecast].
@ProviderFor(formattedForecast)
final formattedForecastProvider =
    AutoDisposeProvider<AsyncValue<List<FormattedForecastItem>>>.internal(
      formattedForecast,
      name: r'formattedForecastProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$formattedForecastHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FormattedForecastRef =
    AutoDisposeProviderRef<AsyncValue<List<FormattedForecastItem>>>;
String _$temperatureUnitNotifierHash() =>
    r'75dbed38d20cc8713097672c4ecf00b6a7a1d078';

/// See also [TemperatureUnitNotifier].
@ProviderFor(TemperatureUnitNotifier)
final temperatureUnitNotifierProvider =
    AutoDisposeNotifierProvider<
      TemperatureUnitNotifier,
      TemperatureUnit
    >.internal(
      TemperatureUnitNotifier.new,
      name: r'temperatureUnitNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$temperatureUnitNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$TemperatureUnitNotifier = AutoDisposeNotifier<TemperatureUnit>;
String _$currentCityNotifierHash() =>
    r'276197fe960815cd2cc721377c77c8445eb65e9d';

/// See also [CurrentCityNotifier].
@ProviderFor(CurrentCityNotifier)
final currentCityNotifierProvider =
    AutoDisposeNotifierProvider<CurrentCityNotifier, String>.internal(
      CurrentCityNotifier.new,
      name: r'currentCityNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$currentCityNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$CurrentCityNotifier = AutoDisposeNotifier<String>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
