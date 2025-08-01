// lib/widgets/weather/weather_icon.dart
import 'package:flutter/material.dart';

class WeatherIcon extends StatelessWidget {
  final String iconCode;
  final double size;

  const WeatherIcon({
    super.key,
    required this.iconCode,
    this.size = 50,
  });

  @override
  Widget build(BuildContext context) {
    return Image.network(
      'https://openweathermap.org/img/wn/$iconCode@2x.png',
      width: size,
      height: size,
      errorBuilder: (context, error, stackTrace) {
        return Icon(
          _getIconForWeather(iconCode),
          size: size,
          color: Theme.of(context).colorScheme.primary,
        );
      },
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return SizedBox(
          width: size,
          height: size,
          child: const Center(
            child: CircularProgressIndicator(),
          ),
        );
      },
    );
  }

  IconData _getIconForWeather(String iconCode) {
    switch (iconCode.substring(0, 2)) {
      case '01': return Icons.wb_sunny; // clear sky
      case '02': return Icons.wb_cloudy; // few clouds
      case '03': return Icons.cloud; // scattered clouds
      case '04': return Icons.cloud; // broken clouds
      case '09': return Icons.grain; // shower rain
      case '10': return Icons.beach_access; // rain
      case '11': return Icons.flash_on; // thunderstorm
      case '13': return Icons.ac_unit; // snow
      case '50': return Icons.foggy; // mist
      default: return Icons.wb_sunny;
    }
  }
}