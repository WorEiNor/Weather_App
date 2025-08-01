import 'package:weather_app/core/utils/temperature_unit.dart';

class FormattedForecastItem {
  final DateTime dateTime;
  final double temperature;
  final int humidity;
  final String description;
  final String icon;
  final TemperatureUnit unit;

  FormattedForecastItem({
    required this.dateTime,
    required this.temperature,
    required this.humidity,
    required this.description,
    required this.icon,
    required this.unit,
  });
}