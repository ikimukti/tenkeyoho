import 'dart:async';

import 'package:tenkoyoho2/model/user_location_model.dart';
import 'package:geolocator/geolocator.dart';

/// Lokasi untuk cuaca kota: akurasi kasar saja, koordinat dibulatkan
/// 2 desimal (~1 km), tanpa reverse-geocoding alamat lengkap yang
/// memang tidak dipakai UI (audit keamanan #16).
class LocationService {
  final StreamController<UserLocation> _locationStreamController =
      StreamController<UserLocation>();
  Stream<UserLocation> get locationStream => _locationStreamController.stream;

  static double _round2(double v) => (v * 100).roundToDouble() / 100;

  Future<Position> _getGeoLocationPosition() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }
    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }
    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.low,
      ),
    );
  }

  LocationService() {
    _getGeoLocationPosition().then((position) {
      _locationStreamController.add(
        UserLocation(
          latitude: _round2(position.latitude),
          longitude: _round2(position.longitude),
          address: null,
          accuracy: position.accuracy,
          altitude: 0,
          speed: 0,
          speedAccuracy: 0,
          heading: 0,
          timestamp: position.timestamp,
          name: null,
          street: null,
          isoCountryCode: null,
          country: null,
          postalCode: null,
          administrativeArea: null,
          subAdministrativeArea: null,
          locality: null,
          subLocality: null,
          thoroughfare: null,
          subThoroughfare: null,
        ),
      );
    }).catchError((Object e) {
      if (!_locationStreamController.isClosed) {
        _locationStreamController.addError(e);
      }
    });
  }

  void dispose() {
    _locationStreamController.close();
  }
}
