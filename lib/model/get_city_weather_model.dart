// To parse this JSON data, do
//
//     final getCityWeatherModel = getCityWeatherModelFromJson(jsonString);

import 'dart:convert';

GetCityWeatherModel getCityWeatherModelFromJson(String str) => GetCityWeatherModel.fromJson(json.decode(str));

String getCityWeatherModelToJson(GetCityWeatherModel data) => json.encode(data.toJson());

class GetCityWeatherModel {
  final CityWeather? data;

  GetCityWeatherModel({
    this.data,
  });

  factory GetCityWeatherModel.fromJson(Map<String, dynamic> json) => GetCityWeatherModel(
    data: json["data"] == null ? null : CityWeather.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "data": data?.toJson(),
  };
}

class CityWeather {
  final String? cityId;
  final DateTime? observedAt;
  final double? temperatureC;
  final double? feelsLikeC;
  final int? humidity;
  final double? windKph;
  final int? pressureHpa;
  final int? uvIndex;
  final Condition? condition;

  CityWeather({
    this.cityId,
    this.observedAt,
    this.temperatureC,
    this.feelsLikeC,
    this.humidity,
    this.windKph,
    this.pressureHpa,
    this.uvIndex,
    this.condition,
  });

  factory CityWeather.fromJson(Map<String, dynamic> json) => CityWeather(
    cityId: json["cityId"],
    observedAt: json["observedAt"] == null ? null : DateTime.parse(json["observedAt"]),
    temperatureC: json["temperatureC"]?.toDouble(),
    feelsLikeC: json["feelsLikeC"]?.toDouble(),
    humidity: json["humidity"],
    windKph: json["windKph"]?.toDouble(),
    pressureHpa: json["pressureHpa"],
    uvIndex: json["uvIndex"],
    condition: json["condition"] == null ? null : Condition.fromJson(json["condition"]),
  );

  Map<String, dynamic> toJson() => {
    "cityId": cityId,
    "observedAt": observedAt?.toIso8601String(),
    "temperatureC": temperatureC,
    "feelsLikeC": feelsLikeC,
    "humidity": humidity,
    "windKph": windKph,
    "pressureHpa": pressureHpa,
    "uvIndex": uvIndex,
    "condition": condition?.toJson(),
  };
}

class Condition {
  final String? code;
  final String? label;
  final String? icon;

  Condition({
    this.code,
    this.label,
    this.icon,
  });

  factory Condition.fromJson(Map<String, dynamic> json) => Condition(
    code: json["code"],
    label: json["label"],
    icon: json["icon"],
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "label": label,
    "icon": icon,
  };
}
