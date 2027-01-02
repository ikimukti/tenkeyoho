import 'package:flutter/material.dart';
import 'package:tenkoyoho2/model/api/weather_api.dart';
import 'package:tenkoyoho2/model/weather_model.dart';

enum WeatherIndoViewState {
  idle,
  loading,
  loaded,
  error,
}

class WeatherIndoViewModel with ChangeNotifier {
  final List<WeatherModel> _weathers = [];
  WeatherIndoViewState _state = WeatherIndoViewState.idle;
  String? _errorMessage;

  WeatherIndoViewState get state => _state;
  String? get errorMessage => _errorMessage;
  List<WeatherModel> get weathers => _weathers;

  void _changeState(WeatherIndoViewState state) {
    _state = state;
    notifyListeners();
  }

  /// Ambil ulang daftar kota; hasil lama diganti, bukan dibuang oleh
  /// flag repeat (issue #6). Aman dipanggil untuk refresh manual.
  Future<void> getAllWeathers() async {
    _changeState(WeatherIndoViewState.loading);
    try {
      final result = await WeatherAPI.getWeathers(_locations);
      _weathers
        ..clear()
        ..addAll(result);
      _errorMessage = null;
      _changeState(WeatherIndoViewState.loaded);
    } catch (e) {
      _errorMessage = 'Gagal memuat cuaca. Periksa koneksi lalu coba lagi.';
      _changeState(WeatherIndoViewState.error);
    }
  }

  void addWeather(WeatherModel weather) {
    _weathers.add(weather);
    notifyListeners();
  }

  static const List<Map> _locations = [
      {
        'city': 'Kediri',
        'code': 'ID',
        'lat': -7.4167,
        'lon': 112.4167,
      },
      {
        'city': 'Jakarta',
        'code': 'ID',
        'lat': -6.9167,
        'lon': 107.6167,
      },
      {
        'city': 'Surabaya',
        'code': 'ID',
        'lat': -7.25,
        'lon': 112.75,
      },
      {
        'city': 'Bali',
        'code': 'ID',
        'lat': -8.75,
        'lon': 115.2167,
      },
      {
        'city': 'Malang',
        'code': 'ID',
        'lat': -7.9167,
        'lon': 112.75,
      },
    ];
}
