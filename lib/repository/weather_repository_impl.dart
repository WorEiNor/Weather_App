import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/models/forecast_response.dart';
import 'package:weather_app/models/weather_response.dart';
import 'package:weather_app/repository/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String _apiKey = '764a90f62230e656c685fa20a29ef8f1'; // Replace with your actual API key
  
  final Dio _dio;

  WeatherRepositoryImpl({Dio? dio}) : _dio = dio ?? Dio() {
    _dio.options.baseUrl = _baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 5);
    _dio.options.receiveTimeout = const Duration(seconds: 3);
    
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.queryParameters.addAll({
            'appid': _apiKey,
            'units': 'metric', // Always fetch in Celsius, convert in UI if needed
          });
          handler.next(options);
        },
        onError: (error, handler) {
          if (error.response?.statusCode == 404) {
            handler.reject(
              DioException(
                requestOptions: error.requestOptions,
                error: Exception('City not found'),
                type: DioExceptionType.badResponse,
              ),
            );
          } else if (error.response?.statusCode == 401) {
            handler.reject(
              DioException(
                requestOptions: error.requestOptions,
                error: Exception('Invalid API key'),
                type: DioExceptionType.badResponse,
              ),
            );
          } else {
            handler.reject(
              DioException(
                requestOptions: error.requestOptions,
                error: Exception('Network error occurred'),
                type: DioExceptionType.connectionError,
              ),
            );
          }
        },
      ),
    );
  }

  @override
  Future<WeatherResponse> getCurrentWeather(Ref ref,String cityName) async {
    try {
      final response = await _dio.get(
        '/weather',
        queryParameters: {'q': cityName},
      );
      
      return WeatherResponse.fromJson(response.data);
    } on DioException catch (e) {
      if (e.error is Exception) {
        throw e.error as Exception;
      }
      throw Exception('Failed to fetch current weather');
    } catch (e) {
      throw Exception('Failed to fetch current weather: $e');
    }
  }

  @override
  Future<ForecastResponse> getForecast(Ref ref,String cityName) async {
    try {
      final response = await _dio.get(
        '/forecast',
        queryParameters: {'q': cityName},
      );
      
      return ForecastResponse.fromJson(response.data);
    } on DioException catch (e) {
      if (e.error is Exception) {
        throw e.error as Exception;
      }
      throw Exception('Failed to fetch weather forecast');
    } catch (e) {
      throw Exception('Failed to fetch weather forecast: $e');
    }
  }

  
}
