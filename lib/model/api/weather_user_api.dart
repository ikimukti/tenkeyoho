import 'package:dio/dio.dart';
import 'package:tenkoyoho2/model/weather_model.dart';

/// Klien Weatherbit satu lokasi. Error jaringan/format dilempar ke
/// pemanggil (bukan model kosong diam-diam) agar UI menampilkan state
/// error + coba lagi (issue #5).
class WeatherUserAPI {
  static Future<WeatherModel> getWeatherUser(
      double latitude, double longitude) async {
    const String weatherbitApiKey =
        String.fromEnvironment('WEATHERBIT_API_KEY');
    final response = await Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 10),
    )).get(
      'https://api.weatherbit.io/v2.0/forecast/daily',
      queryParameters: {
        'lat': latitude,
        'lon': longitude,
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
}
