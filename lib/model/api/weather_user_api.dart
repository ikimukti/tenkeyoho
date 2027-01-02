import 'package:dio/dio.dart';
// import 'package:flutter/foundation.dart';
import 'package:tenkoyoho2/model/weather_model.dart';

class WeatherUserAPI {
  static Future<WeatherModel> getWeatherUser(
      double latitude, double longitude) async {
    const String weatherbitApiKey =
        String.fromEnvironment('WEATHERBIT_API_KEY');
    WeatherModel weather = WeatherModel();
    try {
      Response response = await Dio(BaseOptions(connectTimeout: const Duration(seconds: 10), receiveTimeout: const Duration(seconds: 15), sendTimeout: const Duration(seconds: 10))).get(
        'https://api.weatherbit.io/v2.0/forecast/daily',
        queryParameters: {
          'lat': latitude,
          'lon': longitude,
          'key': weatherbitApiKey,
        },
      );
      // print('weather ABC : ${response.data}');
      weather = WeatherModel.fromJson(response.data);
      // print('weather ABCD : ${weather}');
      // print('response: ${response.data}');
      // print('weather: ${weather.cityName}');
    } catch (e) {
      // if (kDebugMode) {
      // print('weather DATA SALAH $e');
      // }
      weather = WeatherModel(
          cityName: '',
          countryCode: '',
          data: [],
          lat: '',
          lon: '',
          stateCode: '',
          timezone: '');
    }
    return weather;
  }
}
