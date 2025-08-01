// test/models/weather_models_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/core/utils/temperature_converter.dart';
import 'package:weather_app/core/utils/temperature_unit.dart';
import 'package:weather_app/models/weather_response.dart';


void main() {
  group('TemperatureConverter', () {
    test('should convert Celsius to Fahrenheit correctly', () {
      expect(TemperatureConverter.celsiusToFahrenheit(0), equals(32));
      expect(TemperatureConverter.celsiusToFahrenheit(100), equals(212));
      expect(TemperatureConverter.celsiusToFahrenheit(25), equals(77));
    });

    test('should convert Fahrenheit to Celsius correctly', () {
      expect(TemperatureConverter.fahrenheitToCelsius(32), equals(0));
      expect(TemperatureConverter.fahrenheitToCelsius(212), equals(100));
      expect(TemperatureConverter.fahrenheitToCelsius(77), equals(25));
    });

    test('should return same temperature when units are equal', () {
      const temp = 25.0;
      expect(
        TemperatureConverter.convert(temp, TemperatureUnit.celsius, TemperatureUnit.celsius),
        equals(temp),
      );
      expect(
        TemperatureConverter.convert(temp, TemperatureUnit.fahrenheit, TemperatureUnit.fahrenheit),
        equals(temp),
      );
    });
  });

  group('WeatherResponse', () {
    test('should create from JSON correctly', () {
      final json = {
        'coord': {'lon': -0.13, 'lat': 51.51},
        'weather': [
          {'id': 300, 'main': 'Drizzle', 'description': 'light intensity drizzle', 'icon': '09d'}
        ],
        'base': 'stations',
        'main': {
          'temp': 280.32,
          'feels_like': 277.59,
          'temp_min': 279.15,
          'temp_max': 281.15,
          'pressure': 1012,
          'humidity': 81
        },
        'visibility': 10000,
        'wind': {'speed': 4.1, 'deg': 80},
        'clouds': {'all': 90},
        'dt': 1485789600,
        'sys': {'type': 1, 'id': 5091, 'country': 'GB', 'sunrise': 1485762037, 'sunset': 1485794875},
        'timezone': 0,
        'id': 2643743,
        'name': 'London',
        'cod': 200
      };

      final weather = WeatherResponse.fromJson(json);
      
      expect(weather.name, equals('London'));
      expect(weather.main.temp, equals(280.32));
      expect(weather.main.humidity, equals(81));
      expect(weather.weather.first.description, equals('light intensity drizzle'));
    });
  });
}



// test/screens/current_weather_screen_test.dart
