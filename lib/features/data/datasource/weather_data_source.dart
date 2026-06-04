import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:weather_app/core/utils/app_constance.dart';
import 'package:weather_app/features/data/model/weather_model.dart';

abstract class RemoteWeatherDataSource {
  Future<WeatherModel> getCurrentWeather(String cityName);
}



class RemoteWeatherDataSourceImpl implements RemoteWeatherDataSource {
  @override
  Future<WeatherModel> getCurrentWeather(String cityName) async {
    try {
      final response = await Dio().get(
        '${AppConstance.baseUrl}/current.json?key=${AppConstance.apiKey}&q=$cityName',
      );
      log(response.data.toString());
      return WeatherModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}