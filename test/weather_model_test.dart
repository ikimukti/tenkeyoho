import 'package:flutter/services.dart';
import 'package:tenkoyoho2/model/data/static_data.dart';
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
  gelombang3Tests();
}

void gelombang3Tests() {
  group('parsing aman (issue #13)', () {
    test('rh double dan code double tidak crash', () {
      final model = WeatherModel.fromJson({
        'city_name': 'Kediri',
        'data': [
          {
            'rh': 70.0,
            'wind_spd': '3.5',
            'weather': {'icon': 'r01d', 'code': 500.0, 'description': 'Light rain'},
          },
        ],
      });
      expect(model.data!.first.rh, 70);
      expect(model.data!.first.windSpd, 3.5);
      expect(model.data!.first.weather!.code, 500);
    });

    test('data bukan list dan entri rusak disaring', () {
      expect(WeatherModel.fromJson({'data': 'rusak'}).data, isEmpty);
      final model = WeatherModel.fromJson({
        'data': [
          'bukan-map',
          {'temp': 30},
        ],
      });
      expect(model.data, hasLength(1));
    });

    test('toMap/fromMap roundtrip wdata JSON (issue #7)', () {
      final model = WeatherModel.fromJson({
        'city_name': 'Kediri',
        'data': [
          {'temp': 30.5, 'rh': 70},
        ],
      });
      final map = model.toMap();
      expect(map['wdata'], isA<String>());
      final restored = WeatherModel.fromMap(
          Map<String, dynamic>.from(map));
      expect(restored.cityName, 'Kediri');
      expect(restored.data!.first.rh, 70);
    });
  });

  group('latar cuaca (issue #9/#14)', () {
    test('kode tak dikenal jatuh ke latar bawaan', () {
      expect(StaticData.backgroundFor(code: 9999),
          StaticData.defaultBackground);
      expect(StaticData.backgroundFor(description: 'Deskripsi Baru'),
          StaticData.defaultBackground);
      expect(StaticData.backgroundFor(), StaticData.defaultBackground);
    });

    test('kode numerik memilih kategori yang benar', () {
      expect(StaticData.backgroundFor(code: 800), 'assets/ClearSky.jpg');
      expect(StaticData.backgroundFor(code: 601), 'assets/snowy.jpg');
      expect(StaticData.backgroundFor(code: 741), 'assets/cloudy.jpeg');
    });

    test('semua latar terpetakan ada di bundle', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      final paths = <String>{
        StaticData.defaultBackground,
        for (final e in StaticData.weatherTypes) e['bg'] as String,
        for (final code in [200, 300, 500, 502, 600, 700, 800, 801, 802, 803, 804, 900])
          StaticData.backgroundFor(code: code),
      };
      for (final path in paths) {
        final data = await rootBundle.load(path);
        expect(data.lengthInBytes, greaterThan(0), reason: path);
      }
    });
  });
}
