// To parse this JSON data, do
//
//     final getCityPlacesModel = getCityPlacesModelFromJson(jsonString);

import 'dart:convert';

GetCityPlacesModel getCityPlacesModelFromJson(String str) => GetCityPlacesModel.fromJson(json.decode(str));

String getCityPlacesModelToJson(GetCityPlacesModel data) => json.encode(data.toJson());

class GetCityPlacesModel {
  final List<CityPlaces>? data;

  GetCityPlacesModel({
    this.data,
  });

  factory GetCityPlacesModel.fromJson(Map<String, dynamic> json) => GetCityPlacesModel(
    data: json["data"] == null ? [] : List<CityPlaces>.from(json["data"]!.map((x) => CityPlaces.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class CityPlaces {
  final String? id;
  final String? name;
  final String? type;

  CityPlaces({
    this.id,
    this.name,
    this.type,
  });

  factory CityPlaces.fromJson(Map<String, dynamic> json) => CityPlaces(
    id: json["id"],
    name: json["name"],
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "type": type,
  };
}
