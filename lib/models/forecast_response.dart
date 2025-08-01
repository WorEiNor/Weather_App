import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/models/forecast_item.dart';

part 'forecast_response.freezed.dart';
part 'forecast_response.g.dart';

@freezed
class ForecastResponse with _$ForecastResponse {
  const factory ForecastResponse({
    required String cod,
    required int message,
    required int cnt,
    required List<ForecastItem> list,
    required City city,
  }) = _ForecastResponse;

  factory ForecastResponse.fromJson(Map<String, dynamic> json) =>
      _$ForecastResponseFromJson(json);
}