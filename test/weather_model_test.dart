import 'package:flutter_test/flutter_test.dart';
import 'package:tenkoyoho2/model/weather_model.dart';

void main() {
  group('WeatherModel constructor', () {
    test('mengisi field dari parameter bernama', () {
      final model = WeatherModel(
        cityName: 'Kediri',
        countryCode: 'ID',
        data: [],
        lat: -7.848,
        lon: 112.4304,
        stateCode: 'JI',
        timezone: 'Asia/Jakarta',
      );

      expect(model.cityName, 'Kediri');
      expect(model.countryCode, 'ID');
      expect(model.data, isEmpty);
      expect(model.lat, -7.848);
      expect(model.lon, 112.4304);
      expect(model.stateCode, 'JI');
      expect(model.timezone, 'Asia/Jakarta');
    });

    test('model kosong fallback API benar-benar kosong, bukan null', () {
      final model = WeatherModel(cityName: '', data: []);

      expect(model.cityName, '');
      expect(model.data, isNotNull);
      expect(model.data, isEmpty);
    });
  });

  group('WeatherModel.fromJson', () {
    test('mem-parsing respons Weatherbit', () {
      final model = WeatherModel.fromJson({
        'city_name': 'Jakarta',
        'country_code': 'ID',
        'lat': -6.1751,
        'lon': 106.8455,
        'state_code': 'JK',
        'timezone': 'Asia/Jakarta',
        'data': [
          {
            'temp': 30.5,
            'rh': 70,
            'weather': {
              'icon': 'c01d',
              'code': 800,
              'description': 'Clear Sky',
            },
          },
        ],
      });

      expect(model.cityName, 'Jakarta');
      expect(model.data, hasLength(1));
      expect(model.data!.first.temp, 30.5);
      expect(model.data!.first.weather!.description, 'Clear Sky');
    });
  });

  group('WeatherModel.fromJson edge', () {
    test('map kosong menghasilkan field null, bukan crash', () {
      final model = WeatherModel.fromJson({});
      expect(model.cityName, isNull);
      expect(model.data, isNull);
    });

    test('toJson mempertahankan kota dan negara', () {
      final json = WeatherModel(cityName: 'Kediri', countryCode: 'ID')
          .toJson();
      expect(json['city_name'], 'Kediri');
      expect(json['country_code'], 'ID');
    });
  });

  group('Weather.fromMap', () {
    test('mengembalikan Weather terisi, bukan null', () {
      final weather = Weather.fromMap({
        'icon': 'r01d',
        'code': 500,
        'description': 'Light rain',
      });

      expect(weather.icon, 'r01d');
      expect(weather.code, 500);
      expect(weather.description, 'Light rain');
    });
  });
}
