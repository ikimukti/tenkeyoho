import 'package:flutter/material.dart';
import 'package:tenkoyoho2/model/api/weather_user_api.dart';
import 'package:tenkoyoho2/model/weather_model.dart';

enum WeatherSearchViewState {
  idle,
  loading,
  loaded,
  error,
}

class WeatherSearchViewModel with ChangeNotifier {
  WeatherModel _weathers = WeatherModel(cityName: '', data: []);
  WeatherSearchViewState _state = WeatherSearchViewState.idle;
  String? _errorMessage;
  double? _lastLatitude;
  double? _lastLongitude;

  WeatherModel get weathers => _weathers;
  WeatherSearchViewState get state => _state;
  String? get errorMessage => _errorMessage;

  void _changeState(WeatherSearchViewState state) {
    _state = state;
    notifyListeners();
  }

  /// Ambil cuaca koordinat; koordinat terakhir diingat agar refresh
  /// dan pencarian kota berikutnya benar-benar mengambil data baru
  /// (issue #4/#5/#6).
  Future<void> getWeathers(double latitude, double longitude) async {
    _lastLatitude = latitude;
    _lastLongitude = longitude;
    _changeState(WeatherSearchViewState.loading);
    try {
      _weathers = await WeatherUserAPI.getWeatherUser(latitude, longitude);
      _errorMessage = null;
      _changeState(WeatherSearchViewState.loaded);
    } catch (e) {
      _errorMessage = 'Gagal memuat cuaca. Periksa koneksi lalu coba lagi.';
      _changeState(WeatherSearchViewState.error);
    }
  }

  Future<void> refresh() async {
    if (_lastLatitude != null && _lastLongitude != null) {
      await getWeathers(_lastLatitude!, _lastLongitude!);
    }
  }

  void addWeather(WeatherModel weather) {
    _weathers = weather;
    notifyListeners();
  }
}
