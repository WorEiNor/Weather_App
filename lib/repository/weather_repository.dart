import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/models/forecast_response.dart';
import 'package:weather_app/models/weather_response.dart';

abstract class WeatherRepository {
  Future<WeatherResponse> getCurrentWeather(Ref ref,String cityName);
  Future<ForecastResponse> getForecast(Ref ref,String cityName);
}
