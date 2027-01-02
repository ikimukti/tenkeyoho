import 'dart:convert';

/// Parsing aman respons Weatherbit (issue #13): angka bisa datang
/// sebagai int/double/string, field bisa null/hilang. Nilai tak valid
/// jadi null, bukan crash tipe di UI.
int? _asInt(dynamic v) =>
    v is num ? v.toInt() : (v is String ? int.tryParse(v) : null);
double? _asDouble(dynamic v) =>
    v is num ? v.toDouble() : (v is String ? double.tryParse(v) : null);
String? _asString(dynamic v) => v?.toString();

List<WData>? _parseData(dynamic raw) {
  if (raw is String && raw.isNotEmpty) {
    try {
      raw = jsonDecode(raw);
    } catch (_) {
      return [];
    }
  }
  if (raw is! List) return raw == null ? null : [];
  return raw
      .whereType<Map>()
      .map((v) => WData.fromJson(Map<String, dynamic>.from(v)))
      .toList();
}

class WeatherModel {
  List<WData>? data;
  String? cityName;
  dynamic lon;
  String? timezone;
  dynamic lat;
  String? countryCode;
  String? stateCode;

  WeatherModel(
      {this.data,
      this.cityName,
      this.lon,
      this.timezone,
      this.lat,
      this.countryCode,
      this.stateCode});

  WeatherModel.fromJson(Map<String, dynamic> json) {
    data = _parseData(json['data']);
    cityName = _asString(json['city_name']);
    lon = _asDouble(json['lon']);
    timezone = _asString(json['timezone']);
    lat = _asDouble(json['lat']);
    countryCode = _asString(json['country_code']);
    stateCode = _asString(json['state_code']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data?.map((v) => v.toJson()).toList();
    }
    data['city_name'] = cityName;
    data['lon'] = lon;
    data['timezone'] = timezone;
    data['lat'] = lat;
    data['country_code'] = countryCode;
    data['state_code'] = stateCode;
    return data;
  }

  Map<String, Object?> toMap() {
    return {
      // Kolom SQLite bernama wdata TEXT: simpan JSON string, bukan
      // List<WData> mentah yang ditolak sqflite (issue #7).
      'wdata': jsonEncode(data?.map((v) => v.toJson()).toList() ?? []),
      'city_name': cityName,
      'lon': lon?.toString(),
      'timezone': timezone,
      'lat': lat?.toString(),
      'country_code': countryCode,
      'state_code': stateCode,
    };
  }

  WeatherModel.fromMap(Map<String, dynamic> map) {
    data = _parseData(map['wdata'] ?? map['data']);
    cityName = _asString(map['city_name']);
    lon = _asDouble(map['lon']);
    timezone = _asString(map['timezone']);
    lat = _asDouble(map['lat']);
    countryCode = _asString(map['country_code']);
    stateCode = _asString(map['state_code']);
  }
}

class WData {
  int? moonriseTs;
  String? windCdir;
  int? rh;
  dynamic pres;
  dynamic highTemp;
  int? sunsetTs;
  dynamic ozone;
  dynamic moonPhase;
  dynamic windGustSpd;
  int? snowDepth;
  int? clouds;
  int? ts;
  int? sunriseTs;
  dynamic appMinTemp;
  dynamic windSpd;
  int? pop;
  String? windCdirFull;
  dynamic slp;
  dynamic moonPhaseLunation;
  String? validDate;
  dynamic appMaxTemp;
  dynamic vis;
  dynamic dewpt;
  int? snow;
  dynamic uv;
  Weather? weather;
  int? windDir;
  dynamic maxDhi;
  int? cloudsHi;
  dynamic precip;
  dynamic lowTemp;
  dynamic maxTemp;
  int? moonsetTs;
  String? datetime;
  dynamic temp;
  dynamic minTemp;
  int? cloudsMid;
  int? cloudsLow;

  WData(
      {this.moonriseTs,
      this.windCdir,
      this.rh,
      this.pres,
      this.highTemp,
      this.sunsetTs,
      this.ozone,
      this.moonPhase,
      this.windGustSpd,
      this.snowDepth,
      this.clouds,
      this.ts,
      this.sunriseTs,
      this.appMinTemp,
      this.windSpd,
      this.pop,
      this.windCdirFull,
      this.slp,
      this.moonPhaseLunation,
      this.validDate,
      this.appMaxTemp,
      this.vis,
      this.dewpt,
      this.snow,
      this.uv,
      this.weather,
      this.windDir,
      this.maxDhi,
      this.cloudsHi,
      this.precip,
      this.lowTemp,
      this.maxTemp,
      this.moonsetTs,
      this.datetime,
      this.temp,
      this.minTemp,
      this.cloudsMid,
      this.cloudsLow});

  WData.fromJson(Map<String, dynamic> json) {
    // print('jsonmoonriseTs: ${json['moonrise_ts']}');
    moonriseTs = _asInt(json['moonrise_ts']);
    windCdir = _asString(json['wind_cdir']);
    rh = _asInt(json['rh']);
    pres = _asDouble(json['pres']);
    highTemp = _asDouble(json['high_temp']);
    sunsetTs = _asInt(json['sunset_ts']);
    ozone = _asDouble(json['ozone']);
    moonPhase = _asDouble(json['moon_phase']);
    windGustSpd = _asDouble(json['wind_gust_spd']);
    snowDepth = _asInt(json['snow_depth']);
    clouds = _asInt(json['clouds']);
    ts = _asInt(json['ts']);
    sunriseTs = _asInt(json['sunrise_ts']);
    appMinTemp = _asDouble(json['app_min_temp']);
    windSpd = _asDouble(json['wind_spd']);
    pop = _asInt(json['pop']);
    windCdirFull = _asString(json['wind_cdir_full']);
    slp = _asDouble(json['slp']);
    moonPhaseLunation = _asDouble(json['moon_phase_lunation']);
    validDate = _asString(json['valid_date']);
    appMaxTemp = _asDouble(json['app_max_temp']);
    vis = _asDouble(json['vis']);
    dewpt = _asDouble(json['dewpt']);
    snow = _asInt(json['snow']);
    uv = _asDouble(json['uv']);
    weather = json['weather'] is Map
        ? Weather.fromJson(Map<String, dynamic>.from(json['weather']))
        : null;
    windDir = _asInt(json['wind_dir']);
    maxDhi = _asDouble(json['max_dhi']);
    cloudsHi = _asInt(json['clouds_hi']);
    precip = _asDouble(json['precip']);
    lowTemp = _asDouble(json['low_temp']);
    maxTemp = _asDouble(json['max_temp']);
    moonsetTs = _asInt(json['moonset_ts']);
    datetime = _asString(json['datetime']);
    temp = _asDouble(json['temp']);
    minTemp = _asDouble(json['min_temp']);
    cloudsMid = _asInt(json['clouds_mid']);
    cloudsLow = _asInt(json['clouds_low']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['moonrise_ts'] = moonriseTs;
    data['wind_cdir'] = windCdir;
    data['rh'] = rh;
    data['pres'] = pres;
    data['high_temp'] = highTemp;
    data['sunset_ts'] = sunsetTs;
    data['ozone'] = ozone;
    data['moon_phase'] = moonPhase;
    data['wind_gust_spd'] = windGustSpd;
    data['snow_depth'] = snowDepth;
    data['clouds'] = clouds;
    data['ts'] = ts;
    data['sunrise_ts'] = sunriseTs;
    data['app_min_temp'] = appMinTemp;
    data['wind_spd'] = windSpd;
    data['pop'] = pop;
    data['wind_cdir_full'] = windCdirFull;
    data['slp'] = slp;
    data['moon_phase_lunation'] = moonPhaseLunation;
    data['valid_date'] = validDate;
    data['app_max_temp'] = appMaxTemp;
    data['vis'] = vis;
    data['dewpt'] = dewpt;
    data['snow'] = snow;
    data['uv'] = uv;
    if (weather != null) {
      data['weather'] = weather!.toJson();
    }
    data['wind_dir'] = windDir;
    data['max_dhi'] = maxDhi;
    data['clouds_hi'] = cloudsHi;
    data['precip'] = precip;
    data['low_temp'] = lowTemp;
    data['max_temp'] = maxTemp;
    data['moonset_ts'] = moonsetTs;
    data['datetime'] = datetime;
    data['temp'] = temp;
    data['min_temp'] = minTemp;
    data['clouds_mid'] = cloudsMid;
    data['clouds_low'] = cloudsLow;
    return data;
  }

  static WData fromMap(dynamic v) {
    if (v is Map) return WData.fromJson(Map<String, dynamic>.from(v));
    return WData();
  }
}

class Weather {
  String? icon;
  int? code;
  String? description;

  Weather({this.icon, this.code, this.description});

  Weather.fromJson(Map<String, dynamic> json) {
    icon = _asString(json['icon']);
    code = _asInt(json['code']);
    description = _asString(json['description']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['icon'] = icon;
    data['code'] = code;
    data['description'] = description;
    return data;
  }

  static Weather fromMap(dynamic v) {
    if (v is Map) return Weather.fromJson(Map<String, dynamic>.from(v));
    return Weather();
  }
}
