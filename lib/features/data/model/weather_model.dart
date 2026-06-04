import 'package:weather_app/features/domain/entities/weather_entities.dart';

class WeatherModel extends WeatherEntities {
  WeatherModel({
    required super.cityName,
    required super.countryName,
    required super.temperature,
    required super.description,
    required super.imageUrl,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json["location"]["name"],
      countryName: json["location"]['country'],
      temperature: json["current"]['temp_f'],
      description: json["current"]["condition"]["text"],
      imageUrl: json["current"]["condition"]["icon"],
    );
  }
}