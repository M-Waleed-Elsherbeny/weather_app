import 'package:weather_app/features/domain/entities/weather_entities.dart';

abstract class BaseWeatherRepository {
  Future<WeatherEntities> getWeatherByCityName(String cityName);
}