import 'package:weather_app/features/domain/entities/weather_entities.dart';
import 'package:weather_app/features/domain/repository/base_weather_repository.dart';

class GetWeatherByCountryName {
  final BaseWeatherRepository repository;

  GetWeatherByCountryName(this.repository);

  Future<WeatherEntities> execute(String cityName) async {
    return await repository.getWeatherByCityName(cityName);
  }
}