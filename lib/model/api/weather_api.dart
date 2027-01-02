import 'package:dio/dio.dart';
import 'package:tenkoyoho2/model/weather_model.dart';

/// Klien Weatherbit daftar kota: request paralel tanpa delay buatan,
/// kegagalan per kota disaring, kegagalan semua kota dilempar sebagai
/// error agar viewmodel bisa menampilkan state error (issue #5/#6).
class WeatherAPI {
  static Dio _dio() => Dio(BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 10),
      ));

  static Future<WeatherModel> _fetchOne(Map location) async {
    const String weatherbitApiKey =
        String.fromEnvironment('WEATHERBIT_API_KEY');
    final response = await _dio().get(
      'https://api.weatherbit.io/v2.0/forecast/daily',
      queryParameters: {
        'city': '${location['city']},${location['code']}',
        'key': weatherbitApiKey,
      },
    );
    if (response.data is! Map) {
      throw const FormatException('Respons cuaca bukan objek JSON');
    }
    final weather =
        WeatherModel.fromJson(Map<String, dynamic>.from(response.data));
    if (weather.data == null || weather.data!.isEmpty) {
      throw const FormatException('Respons cuaca tanpa data harian');
    }
    return weather;
  }

  static Future<List<WeatherModel>> getWeathers(
      List<Map> locationList) async {
    final results = await Future.wait(
      locationList.map((location) async {
        try {
          return await _fetchOne(location);
        } catch (_) {
          return null;
        }
      }),
    );
    final weathers = results.whereType<WeatherModel>().toList();
    if (weathers.isEmpty) {
      throw StateError('Semua permintaan cuaca kota gagal');
    }
    return weathers;
  }
}
