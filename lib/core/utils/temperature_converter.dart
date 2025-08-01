import 'package:weather_app/core/utils/temperature_unit.dart';

class TemperatureConverter {
  static double celsiusToFahrenheit(double celsius) {
    return (celsius * 9 / 5) + 32;
  }

  static double fahrenheitToCelsius(double fahrenheit) {
    return (fahrenheit - 32) * 5 / 9;
  }

  static double convert(double temperature, TemperatureUnit from, TemperatureUnit to) {
    if (from == to) return temperature;
    
    if (from == TemperatureUnit.celsius && to == TemperatureUnit.fahrenheit) {
      return celsiusToFahrenheit(temperature);
    } else {
      return fahrenheitToCelsius(temperature);
    }
  }
}