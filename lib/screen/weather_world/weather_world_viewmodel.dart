import 'package:flutter/material.dart';
import 'package:tenkoyoho2/model/api/weather_api.dart';
import 'package:tenkoyoho2/model/weather_model.dart';

enum WeatherWorldViewState {
  idle,
  loading,
  loaded,
  error,
}

class WeatherWorldViewModel with ChangeNotifier {
  final List<WeatherModel> _weathers = [];
  WeatherWorldViewState _state = WeatherWorldViewState.idle;
  String? _errorMessage;

  WeatherWorldViewState get state => _state;
  String? get errorMessage => _errorMessage;
  List<WeatherModel> get weathers => _weathers;

  void _changeState(WeatherWorldViewState state) {
    _state = state;
    notifyListeners();
  }

  /// Ambil ulang daftar kota; hasil lama diganti, bukan dibuang oleh
  /// flag repeat (issue #6). Aman dipanggil untuk refresh manual.
  Future<void> getAllWeathers() async {
    _changeState(WeatherWorldViewState.loading);
    try {
      final result = await WeatherAPI.getWeathers(_locations);
      _weathers
        ..clear()
        ..addAll(result);
      _errorMessage = null;
      _changeState(WeatherWorldViewState.loaded);
    } catch (e) {
      _errorMessage = 'Gagal memuat cuaca. Periksa koneksi lalu coba lagi.';
      _changeState(WeatherWorldViewState.error);
    }
  }

  void addWeather(WeatherModel weather) {
    _weathers.add(weather);
    notifyListeners();
  }

  static const List<Map> _locations = [
      {
        'city': 'New York',
        'code': 'US',
        'lat': 40.7128,
        'lon': -74.0060,
      },
      {
        'city': 'Jakarta',
        'code': 'ID',
        'lat': -6.1751,
        'lon': 106.8455,
      },
      {
        'city': 'London',
        'code': 'GB',
        'lat': 51.5074,
        'lon': -0.1278,
      },
      {
        'city': 'Tokyo',
        'code': 'JP',
        'lat': 35.6895,
        'lon': 139.6917,
      },
      {
        'city': 'Sydney',
        'code': 'AU',
        'lat': -33.8688,
        'lon': 151.2093,
      },
    ];
}
