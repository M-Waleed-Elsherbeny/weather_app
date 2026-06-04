import 'package:weather_app/features/data/datasource/weather_data_source.dart';
import 'package:weather_app/features/domain/entities/weather_entities.dart';
import 'package:weather_app/features/domain/repository/base_weather_repository.dart';

class WeatherRepository implements BaseWeatherRepository {
  final RemoteWeatherDataSource remoteWeatherDataSource;
  WeatherRepository(this.remoteWeatherDataSource);

  @override
  Future<WeatherEntities> getWeatherByCityName(String cityName) {
    return remoteWeatherDataSource.getCurrentWeather(cityName);
  }
}