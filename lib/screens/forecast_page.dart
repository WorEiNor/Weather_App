import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/models/formatted_forecast_item.dart';
import 'package:weather_app/providers/weather_provider.dart';
import 'package:weather_app/core/utils/temperature_unit.dart';
import 'package:weather_app/widgets/custom_error_widget.dart';
import 'package:weather_app/widgets/forecast_item.dart';
import 'package:weather_app/widgets/loading_widget.dart';


class ForecastPage extends ConsumerWidget {
  const ForecastPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final forecastAsync = ref.watch(formattedForecastProvider);
    final city = ref.watch(currentCityNotifierProvider);
    final temperatureUnit = ref.watch(temperatureUnitNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Forecast - $city'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'toggle_unit') {
                ref.read(temperatureUnitNotifierProvider.notifier).toggleUnit();
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'toggle_unit',
                child: Row(
                  children: [
                    const Icon(Icons.thermostat),
                    const SizedBox(width: 8),
                    Text('Switch to ${temperatureUnit == TemperatureUnit.celsius 
                        ? TemperatureUnit.fahrenheit.name 
                        : TemperatureUnit.celsius.name}'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: forecastAsync.when(
        data: (forecastItems) => _buildForecastList(forecastItems, context),
        loading: () => const LoadingWidget(message: 'Loading forecast data...'),
        error: (error, stack) => CustomErrorWidget(
          message: error.toString(),
          onRetry: () => ref.invalidate(formattedForecastProvider),
        ),
      ),
    );
  }

  Widget _buildForecastList(List<FormattedForecastItem> items, BuildContext context) {
    if (items.isEmpty) {
      return const Center(
        child: Text('No forecast data available'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return ForecastItemWidget(item: items[index]);
      },
    );
  }
}