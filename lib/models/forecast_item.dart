import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:weather_app/models/clouds.dart';
import 'package:weather_app/models/main_model.dart';
import 'package:weather_app/models/sys.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/models/wind.dart';

part 'forecast_item.freezed.dart';
part 'forecast_item.g.dart';


@freezed
class ForecastItem with _$ForecastItem {
  const factory ForecastItem({
    required int dt,
    required Main main,
    required List<Weather> weather,
    required Clouds clouds,
    required Wind wind,
    required int visibility,
    required double pop,
    required Sys sys,
    @JsonKey(name: 'dt_txt') required String dtTxt,
  }) = _ForecastItem;

  factory ForecastItem.fromJson(Map<String, dynamic> json) =>
      _$ForecastItemFromJson(json);
}