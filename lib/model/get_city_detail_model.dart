// To parse this JSON data, do
//
//     final getCityDetailModel = getCityDetailModelFromJson(jsonString);

import 'dart:convert';

GetCityDetailModel getCityDetailModelFromJson(String str) => GetCityDetailModel.fromJson(json.decode(str));

String getCityDetailModelToJson(GetCityDetailModel data) => json.encode(data.toJson());

class GetCityDetailModel {
  final CityDetail? data;

  GetCityDetailModel({
    this.data,
  });

  factory GetCityDetailModel.fromJson(Map<String, dynamic> json) => GetCityDetailModel(
    data: json["data"] == null ? null : CityDetail.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "data": data?.toJson(),
  };
}

class CityDetail {
  final String? id;
  final String? name;
  final String? country;
  final String? region;
  final String? tagline;
  final int? population;
  final Coordinates? coordinates;
  final String? timezone;

  CityDetail({
    this.id,
    this.name,
    this.country,
    this.region,
    this.tagline,
    this.population,
    this.coordinates,
    this.timezone,
  });

  factory CityDetail.fromJson(Map<String, dynamic> json) => CityDetail(
    id: json["id"],
    name: json["name"],
    country: json["country"],
    region: json["region"],
    tagline: json["tagline"],
    population: json["population"],
    coordinates: json["coordinates"] == null ? null : Coordinates.fromJson(json["coordinates"]),
    timezone: json["timezone"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "country": country,
    "region": region,
    "tagline": tagline,
    "population": population,
    "coordinates": coordinates?.toJson(),
    "timezone": timezone,
  };
}

class Coordinates {
  final double? lat;
  final double? lon;

  Coordinates({
    this.lat,
    this.lon,
  });

  factory Coordinates.fromJson(Map<String, dynamic> json) => Coordinates(
    lat: json["lat"]?.toDouble(),
    lon: json["lon"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "lat": lat,
    "lon": lon,
  };
}
