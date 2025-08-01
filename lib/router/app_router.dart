import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:weather_app/screens/current_weather_page.dart';
import 'package:weather_app/screens/forecast_page.dart';

class AppRoutes {
  static const String home = '/';
  static const String forecast = '/forecast';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      builder: (context, state) => const CurrentWeatherPage(),
    ),
    GoRoute(
      path: AppRoutes.forecast,
      name: 'forecast',
      builder: (context, state) => const ForecastPage(),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(
      title: const Text('Error'),
    ),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.red,
          ),
          const SizedBox(height: 16),
          Text(
            'Page not found: ${state.matchedLocation}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => context.go(AppRoutes.home),
            child: const Text('Go Home'),
          ),
        ],
      ),
    ),
  ),
);