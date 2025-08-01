import 'package:weather_app/core/utils/temperature_unit.dart';

class FormattedWeatherData {
  final String cityName;
  final double temperature;
  final int humidity;
  final String description;
  final String icon;
  final TemperatureUnit unit;

  FormattedWeatherData({
    required this.cityName,
    required this.temperature,
    required this.humidity,
    required this.description,
    required this.icon,
    required this.unit,
  });
}