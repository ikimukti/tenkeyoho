import 'package:flutter/material.dart';
import 'package:tenkoyoho2/model/api/weather_api.dart';
import 'package:tenkoyoho2/model/weather_model.dart';

enum WeatherViewState {
  idle,
  loading,
  loaded,
  error,
}

class WeatherViewModel with ChangeNotifier {
  final List<WeatherModel> _weathers = [];
  WeatherViewState _state = WeatherViewState.idle;
  String? _errorMessage;

  WeatherViewState get state => _state;
  String? get errorMessage => _errorMessage;
  List<WeatherModel> get weathers => _weathers;

  void _changeState(WeatherViewState state) {
    _state = state;
    notifyListeners();
  }

  /// Ambil ulang daftar kota; hasil lama diganti, bukan dibuang oleh
  /// flag repeat (issue #6). Aman dipanggil untuk refresh manual.
  Future<void> getAllWeathers() async {
    _changeState(WeatherViewState.loading);
    try {
      final result = await WeatherAPI.getWeathers(_locations);
      _weathers
        ..clear()
        ..addAll(result);
      _errorMessage = null;
      _changeState(WeatherViewState.loaded);
    } catch (e) {
      _errorMessage = 'Gagal memuat cuaca. Periksa koneksi lalu coba lagi.';
      _changeState(WeatherViewState.error);
    }
  }

  void addWeather(WeatherModel weather) {
    _weathers.add(weather);
    notifyListeners();
  }

  static const List<Map> _locations = [
      {
        'city': 'Jakarta',
        'code': 'ID',
        'lat': -6.1751,
        'lon': 106.8455,
      },
      {
        'city': 'Kediri',
        'code': 'ID',
        'lat': -7.848,
        'lon': 112.4304,
      },
      {
        'city': 'Bandung',
        'code': 'ID',
        'lat': -6.9175,
        'lon': 107.6191,
      },
    ];
}
