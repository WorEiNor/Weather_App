import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:weather_app/models/forecast_response.dart';
import 'package:weather_app/models/formatted_forecast_item.dart';
import 'package:weather_app/models/formatted_weather_data.dart';
import 'package:weather_app/models/weather_response.dart';
import 'package:weather_app/repository/weather_repository.dart';
import 'package:weather_app/repository/weather_repository_impl.dart';
import 'package:weather_app/core/utils/temperature_converter.dart';
import 'package:weather_app/core/utils/temperature_unit.dart';

part 'weather_provider.g.dart';

// Repository provider
@riverpod
WeatherRepository weatherRepository(Ref ref) {
  return WeatherRepositoryImpl();
}

// Temperature unit provider
@riverpod
class TemperatureUnitNotifier extends _$TemperatureUnitNotifier {
  @override
  TemperatureUnit build() => TemperatureUnit.celsius;

  void toggleUnit() {
    state = state == TemperatureUnit.celsius 
        ? TemperatureUnit.fahrenheit 
        : TemperatureUnit.celsius;
  }
}

// Current city provider
@riverpod
class CurrentCityNotifier extends _$CurrentCityNotifier {
  @override
  String build() => '';

  void setCity(String city) {
    state = city.trim();
  }
}

// Current weather provider
@riverpod
Future<WeatherResponse> currentWeather(Ref ref) async { 
  final city = ref.watch(currentCityNotifierProvider);
  final repository = ref.watch(weatherRepositoryProvider);
  
  if (city.isEmpty) {
    throw Exception('Please enter a city name');
  }
  
  return repository.getCurrentWeather(ref, city);
}

// Forecast provider
@riverpod
Future<ForecastResponse> weatherForecast(Ref ref) async {
  final city = ref.watch(currentCityNotifierProvider);
  final repository = ref.watch(weatherRepositoryProvider);
  
  if (city.isEmpty) {
    throw Exception('Please enter a city name');
  }
  
  return repository.getForecast(ref, city);
}

// Formatted current weather provider
@riverpod
AsyncValue<FormattedWeatherData> formattedCurrentWeather(Ref ref) {
  final weatherAsync = ref.watch(currentWeatherProvider);
  final unit = ref.watch(temperatureUnitNotifierProvider);
  
  return weatherAsync.when(
    data: (weather) {
      final temperature = unit == TemperatureUnit.celsius 
          ? weather.main.temp
          : TemperatureConverter.celsiusToFahrenheit(weather.main.temp);
      
      return AsyncValue.data(
        FormattedWeatherData(
          cityName: weather.name,
          temperature: temperature,
          humidity: weather.main.humidity,
          description: weather.weather.first.description,
          icon: weather.weather.first.icon,
          unit: unit,
        ),
      );
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stack) => AsyncValue.error(error, stack),
  );
}

// Formatted forecast provider
@riverpod
AsyncValue<List<FormattedForecastItem>> formattedForecast(Ref ref) {
  final forecastAsync = ref.watch(weatherForecastProvider);
  final unit = ref.watch(temperatureUnitNotifierProvider);
  
  return forecastAsync.when(
    data: (forecast) {
      final formattedItems = forecast.list.map((item) {
        final temperature = unit == TemperatureUnit.celsius 
            ? item.main.temp
            : TemperatureConverter.celsiusToFahrenheit(item.main.temp);
        
        return FormattedForecastItem(
          dateTime: DateTime.fromMillisecondsSinceEpoch(item.dt * 1000),
          temperature: temperature,
          humidity: item.main.humidity,
          description: item.weather.first.description,
          icon: item.weather.first.icon,
          unit: unit,
        );
      }).toList();
      
      return AsyncValue.data(formattedItems);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stack) => AsyncValue.error(error, stack),
  );
}

