import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:tenkoyoho2/model/weather_model.dart';

class WeatherAPI {
  static Future<List<WeatherModel>> getWeathers(List<Map> locationList) async {
    const String weatherbitApiKey =
        String.fromEnvironment('WEATHERBIT_API_KEY');
    List<WeatherModel> weathers = [];
    for (var i = 0; i < locationList.length; i++) {
      Map location = locationList[i];
      String city = location['city'];
      String code = location['code'];
      // double lat = location['lat'];
      // double lon = location['lon'];
      try {
        Response response =
            await Future.delayed(const Duration(seconds: 1), () async {
          return await Dio(BaseOptions(connectTimeout: const Duration(seconds: 10), receiveTimeout: const Duration(seconds: 15), sendTimeout: const Duration(seconds: 10))).get(
            'https://api.weatherbit.io/v2.0/forecast/daily',
            queryParameters: {'city': '$city,$code', 'key': weatherbitApiKey},
          );
        });
        // print('response: ${response.data}');
        WeatherModel weather = WeatherModel.fromJson(response.data);
        // print('weather: ${weather.cityName}');
        weathers.add(weather);
      } catch (e) {
        if (kDebugMode) {
          print(e);
        }
        weathers.add(WeatherModel(
            cityName: '',
            countryCode: '',
            data: [],
            lat: '',
            lon: '',
            stateCode: '',
            timezone: ''));
      }
    }
    return weathers;
  }
}
