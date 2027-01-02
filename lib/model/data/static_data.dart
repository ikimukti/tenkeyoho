class StaticData {
  /// Latar bawaan yang selalu ada di bundle (issue #9/#14).
  static const String defaultBackground = 'assets/sunny.jpg';

  /// Pilih latar dari kode cuaca numerik Weatherbit (stabil), jatuh ke
  /// pencocokan deskripsi, lalu latar bawaan. Tidak pernah kosong dan
  /// tidak pernah menunjuk berkas yang tidak ada di assets/.
  static String backgroundFor({int? code, String? description}) {
    if (code != null) {
      if (code >= 200 && code < 300) {
        return 'assets/Thunderstormwithrain.jpg';
      }
      if (code >= 300 && code < 400) return 'assets/LightDrizzle.jpg';
      if (code >= 500 && code < 600) {
        return code >= 502 ? 'assets/HeavyRain.jpg' : 'assets/LightRain.jpg';
      }
      if (code >= 600 && code < 700) return 'assets/snowy.jpg';
      if (code >= 700 && code < 800) return 'assets/cloudy.jpeg';
      if (code == 800) return 'assets/ClearSky.jpg';
      if (code == 801) return 'assets/FewClouds.jpg';
      if (code == 802) return 'assets/ScatteredClouds.jpg';
      if (code == 803) return 'assets/BrokenClouds.jpg';
      if (code == 804) return 'assets/OvercastClouds.jpg';
      if (code >= 900) return 'assets/rainy.jpg';
    }
    if (description != null) {
      for (final entry in weatherTypes) {
        if (entry['weatherType'] == description) {
          return entry['bg'] as String;
        }
      }
    }
    return defaultBackground;
  }

  static const List<Map> weatherTypes = [
    {
      'weatherType': 'Thunderstorm with light rain',
      'bg': 'assets/Thunderstormwithlightrain.jpg',
    },
    {
      'weatherType': 'Thunderstorm with rain',
      'bg': 'assets/Thunderstormwithrain.jpg',
    },
    {
      'weatherType': 'Thunderstorm with heavy rain',
      'bg': 'assets/Thunderstormwithheavyrain.jpg',
    },
    {
      'weatherType': 'Thunderstorm with light drizzle',
      'bg': 'assets/Thunderstormwithlightdrizzle.jpg',
    },
    {
      'weatherType': 'Thunderstorm with drizzle',
      'bg': 'assets/Thunderstormwithdrizzle.jpg',
    },
    {
      'weatherType': 'Thunderstorm with heavy drizzle',
      'bg': 'assets/Thunderstormwithheavydrizzle.jpg',
    },
    {
      'weatherType': 'Thunderstorm with Hail',
      'bg': 'assets/ThunderstormwithHail.jpg',
    },
    {
      'weatherType': 'Light Drizzle',
      'bg': 'assets/LightDrizzle.jpg',
    },
    {
      'weatherType': 'Drizzle',
      'bg': 'assets/LightDrizzle.jpg',
    },
    {
      'weatherType': 'Heavy Drizzle',
      'bg': 'assets/LightDrizzle.jpg',
    },
    {
      'weatherType': 'Light rain',
      'bg': 'assets/LightRain.jpg',
    },
    {
      'weatherType': 'Moderate rain',
      'bg': 'assets/ModerateRain.jpg',
    },
    {
      'weatherType': 'Heavy rain',
      'bg': 'assets/HeavyRain.jpg',
    },
    {
      'weatherType': 'Freezing rain',
      'bg': 'assets/LightRain.jpg',
    },
    {
      'weatherType': 'Light shower rain',
      'bg': 'assets/LightShowerRain.jpg',
    },
    {
      'weatherType': 'Shower rain',
      'bg': 'assets/LightRain.jpg',
    },
    {
      'weatherType': 'Heavy shower rain',
      'bg': 'assets/HeavyRain.jpg',
    },
    {
      'weatherType': 'Light snow',
      'bg': 'assets/snowy.jpg',
    },
    {
      'weatherType': 'Snow',
      'bg': 'assets/snowy.jpg',
    },
    {
      'weatherType': 'Heavy snow',
      'bg': 'assets/snowy.jpg',
    },
    {
      'weatherType': 'Mix snow/rain',
      'bg': 'assets/snowy.jpg',
    },
    {
      'weatherType': 'Sleet',
      'bg': 'assets/snowy.jpg',
    },
    {
      'weatherType': 'Heavy sleet',
      'bg': 'assets/snowy.jpg',
    },
    {
      'weatherType': 'Snow shower',
      'bg': 'assets/snowy.jpg',
    },
    {
      'weatherType': 'Heavy snow shower',
      'bg': 'assets/snowy.jpg',
    },
    {
      'weatherType': 'Flurries',
      'bg': 'assets/snowy.jpg',
    },
    {
      'weatherType': 'Mist',
      'bg': 'assets/cloudy.jpeg',
    },
    {
      'weatherType': 'Smoke',
      'bg': 'assets/cloudy.jpeg',
    },
    {
      'weatherType': 'Haze',
      'bg': 'assets/cloudy.jpeg',
    },
    {
      'weatherType': 'Sand/dust',
      'bg': 'assets/cloudy.jpeg',
    },
    {
      'weatherType': 'Fog',
      'bg': 'assets/cloudy.jpeg',
    },
    {
      'weatherType': 'Freezing Fog',
      'bg': 'assets/cloudy.jpeg',
    },
    {
      'weatherType': 'Clear Sky',
      'bg': 'assets/ClearSky.jpg',
    },
    {
      'weatherType': 'Few clouds',
      'bg': 'assets/FewClouds.jpg',
    },
    {
      'weatherType': 'Scattered clouds',
      'bg': 'assets/ScatteredClouds.jpg',
    },
    {
      'weatherType': 'Broken clouds',
      'bg': 'assets/BrokenClouds.jpg',
    },
    {
      'weatherType': 'Overcast clouds',
      'bg': 'assets/OvercastClouds.jpg',
    },
    {
      'weatherType': 'Unknown Precipitation',
      'bg': 'assets/rainy.jpg',
    },
  ];
  static const List<Map> country = [
    {
      'country': 'Afghanistan',
      'code': 'AF',
      'city': 'Kabul',
      'lat': 34.5,
      'lon': 69.17,
    },
    {
      'country': 'Albania',
      'code': 'AL',
      'city': 'Tirana',
      'lat': 41.33,
      'lon': 19.83,
    },
    {
      'country': 'Algeria',
      'code': 'DZ',
      'city': 'Algiers',
      'lat': 36.75,
      'lon': 3.08,
    },
    {
      'country': 'Andorra',
      'code': 'AD',
      'city': 'Andorra la Vella',
      'lat': 42.5,
      'lon': 1.6,
    },
    {
      'country': 'Angola',
      'code': 'AO',
      'city': 'Luanda',
      'lat': -8.83,
      'lon': 13.28,
    },
    {
      'country': 'Antigua and Barbuda',
      'code': 'AG',
      'city': 'Saint John\'s',
      'lat': 17.11,
      'lon': -61.85,
    },
    {
      'country': 'Argentina',
      'code': 'AR',
      'city': 'Buenos Aires',
      'lat': -34.6,
      'lon': -58.38,
    },
    {
      'country': 'Armenia',
      'code': 'AM',
      'city': 'Yerevan',
      'lat': 40.17,
      'lon': 44.5,
    },
    {
      'country': 'Australia',
      'code': 'AU',
      'city': 'Canberra',
      'lat': -35.28,
      'lon': 149.13,
    },
    {
      'country': 'Austria',
      'code': 'AT',
      'city': 'Vienna',
      'lat': 48.2,
      'lon': 16.37,
    },
    {
      'country': 'Azerbaijan',
      'code': 'AZ',
      'city': 'Baku',
      'lat': 40.5,
      'lon': 47.83,
    },
    {
      'country': 'Bahamas',
      'code': 'BS',
      'city': 'Nassau',
      'lat': 25.03,
      'lon': -77.35,
    },
    {
      'country': 'Bahrain',
      'code': 'BH',
      'city': 'Manama',
      'lat': 26.0,
      'lon': 50.55,
    },
    {
      'country': 'Bangladesh',
      'code': 'BD',
      'city': 'Dhaka',
      'lat': 23.7,
      'lon': 90.37,
    },
    {
      'country': 'Barbados',
      'code': 'BB',
      'city': 'Bridgetown',
      'lat': 13.1,
      'lon': -59.33,
    },
    {
      'country': 'Belarus',
      'code': 'BY',
      'city': 'Minsk',
      'lat': 53.9,
      'lon': 27.5,
    },
    {
      'country': 'Belgium',
      'code': 'BE',
      'city': 'Brussels',
      'lat': 50.8,
      'lon': 4.33,
    },
    {
      'country': 'Belize',
      'code': 'BZ',
      'city': 'Belmopan',
      'lat': 17.25,
      'lon': -88.77,
    },
    {
      'country': 'Benin',
      'code': 'BJ',
      'city': 'Porto-Novo',
      'lat': 6.48,
      'lon': 2.63,
    },
    {
      'country': 'Bhutan',
      'code': 'BT',
      'city': 'Thimphu',
      'lat': 27.5,
      'lon': 90.5,
    },
    {
      'country': 'Bolivia',
      'code': 'BO',
      'city': 'Sucre',
      'lat': -19.03,
      'lon': -65.25,
    },
    {
      'country': 'Bosnia and Herzegovina',
      'code': 'BA',
      'city': 'Sarajevo',
      'lat': 43.85,
      'lon': 18.33,
    },
    {
      'country': 'Botswana',
      'code': 'BW',
      'city': 'Gaborone',
      'lat': -21.95,
      'lon': 25.85,
    },
    {
      'country': 'Brazil',
      'code': 'BR',
      'city': 'Brasilia',
      'lat': -15.78,
      'lon': -47.92,
    },
    {
      'country': 'Brunei',
      'code': 'BN',
      'city': 'Bandar Seri Begawan',
      'lat': 4.93,
      'lon': 114.9,
    },
    {
      'country': 'Bulgaria',
      'code': 'BG',
      'city': 'Sofia',
      'lat': 42.7,
      'lon': 23.33,
    },
    {
      'country': 'Burkina Faso',
      'code': 'BF',
      'city': 'Ouagadougou',
      'lat': 12.2,
      'lon': -1.5,
    },
    {
      'country': 'Burundi',
      'code': 'BI',
      'city': 'Bujumbura',
      'lat': -3.37,
      'lon': 29.33,
    },
    {
      'country': 'Cambodia',
      'code': 'KH',
      'city': 'Phnom Penh',
      'lat': 11.55,
      'lon': 104.9,
    },
    {
      'country': 'Cameroon',
      'code': 'CM',
      'city': 'Yaounde',
      'lat': 3.87,
      'lon': 11.52,
    },
    {
      'country': 'Canada',
      'code': 'CA',
      'city': 'Ottawa',
      'lat': 45.42,
      'lon': -75.69,
    },
    {
      'country': 'Cape Verde',
      'code': 'CV',
      'city': 'Praia',
      'lat': 14.92,
      'lon': -23.5,
    },
    {
      'country': 'Cayman Islands',
      'code': 'KY',
      'city': 'George Town',
      'lat': 19.3,
      'lon': -81.25,
    },
    {
      'country': 'Central African Republic',
      'code': 'CF',
      'city': 'Bangui',
      'lat': 4.36,
      'lon': 18.58,
    },
    {
      'country': 'Chad',
      'code': 'TD',
      'city': 'N\'Djamena',
      'lat': 12.1,
      'lon': 15.03,
    },
    {
      'country': 'Chile',
      'code': 'CL',
      'city': 'Santiago',
      'lat': -33.45,
      'lon': -70.67,
    },
    {
      'country': 'China',
      'code': 'CN',
      'city': 'Beijing',
      'lat': 39.55,
      'lon': 116.25,
    },
    {
      'country': 'Colombia',
      'code': 'CO',
      'city': 'Bogota',
      'lat': 4.6,
      'lon': -74.08,
    },
    {
      'country': 'Comoros',
      'code': 'KM',
      'city': 'Moroni',
      'lat': -11.7,
      'lon': 43.23,
    },
    {
      'country': 'Congo',
      'code': 'CG',
      'city': 'Brazzaville',
      'lat': -4.25,
      'lon': 15.28,
    },
    {
      'country': 'Cook Islands',
      'code': 'CK',
      'city': 'Avarua',
      'lat': -21.2,
      'lon': -159.77,
    },
    {
      'country': 'Costa Rica',
      'code': 'CR',
      'city': 'San Jose',
      'lat': 9.92,
      'lon': -84.08,
    },
    {
      'country': 'Cote d\'Ivoire',
      'code': 'CI',
      'city': 'Yamoussoukro',
      'lat': 6.8,
      'lon': -5.28,
    },
    {
      'country': 'Croatia',
      'code': 'HR',
      'city': 'Zagreb',
      'lat': 45.8,
      'lon': 15.98,
    },
    {
      'country': 'Cuba',
      'code': 'CU',
      'city': 'Havana',
      'lat': 23.13,
      'lon': -82.36,
    },
    {
      'country': 'Cyprus',
      'code': 'CY',
      'city': 'Nicosia',
      'lat': 35.16,
      'lon': 33.36,
    },
    {
      'country': 'Czech Republic',
      'code': 'CZ',
      'city': 'Prague',
      'lat': 50.08,
      'lon': 14.42,
    },
    {
      'country': 'Denmark',
      'code': 'DK',
      'city': 'Copenhagen',
      'lat': 55.67,
      'lon': 12.56,
    },
    {
      'country': 'Djibouti',
      'code': 'DJ',
      'city': 'Djibouti',
      'lat': 11.58,
      'lon': 43.15,
    },
    {
      'country': 'Dominica',
      'code': 'DM',
      'city': 'Roseau',
      'lat': 15.3,
      'lon': -61.4,
    },
    {
      'country': 'Dominican Republic',
      'code': 'DO',
      'city': 'Santo Domingo',
      'lat': 18.47,
      'lon': -69.9,
    },
    {
      'country': 'East Timor',
      'code': 'TP',
      'city': 'Dili',
      'lat': -8.55,
      'lon': 125.58,
    },
    {
      'country': 'Ecuador',
      'code': 'EC',
      'city': 'Quito',
      'lat': -0.2,
      'lon': -78.5,
    },
    {
      'country': 'Egypt',
      'code': 'EG',
      'city': 'Cairo',
      'lat': 30.03,
      'lon': 31.25,
    },
    {
      'country': 'El Salvador',
      'code': 'SV',
      'city': 'San Salvador',
      'lat': 13.7,
      'lon': -89.2,
    },
    {
      'country': 'Equatorial Guinea',
      'code': 'GQ',
      'city': 'Malabo',
      'lat': 3.75,
      'lon': 8.78,
    },
    {
      'country': 'Eritrea',
      'code': 'ER',
      'city': 'Asmara',
      'lat': 15.33,
      'lon': 39.32,
    },
    {
      'country': 'Estonia',
      'code': 'EE',
      'city': 'Tallinn',
      'lat': 59.4,
      'lon': 24.72,
    },
    {
      'country': 'Ethiopia',
      'code': 'ET',
      'city': 'Addis Ababa',
      'lat': 8.98,
      'lon': 38.55,
    },
    {
      'country': 'Falkland Islands',
      'code': 'FK',
      'city': 'Stanley',
      'lat': -51.75,
      'lon': -57.85,
    },
    {
      'country': 'Faroe Islands',
      'code': 'FO',
      'city': 'Torshavn',
      'lat': 62.0,
      'lon': -6.77,
    },
    {
      'country': 'Fiji',
      'code': 'FJ',
      'city': 'Suva',
      'lat': -18.13,
      'lon': 178.42,
    },
    {
      'country': 'Finland',
      'code': 'FI',
      'city': 'Helsinki',
      'lat': 60.17,
      'lon': 24.94,
    },
    {
      'country': 'France',
      'code': 'FR',
      'city': 'Paris',
      'lat': 48.85,
      'lon': 2.35,
    },
    {
      'country': 'French Guiana',
      'code': 'GF',
      'city': 'Cayenne',
      'lat': 4.92,
      'lon': -52.3,
    },
    {
      'country': 'French Polynesia',
      'code': 'PF',
      'city': 'Papeete',
      'lat': -15.9,
      'lon': -140.9,
    },
    {
      'country': 'French Southern Territories',
      'code': 'TF',
      'city': 'Port-aux-Français',
      'lat': -49.35,
      'lon': 69.25,
    },
    {
      'country': 'Gabon',
      'code': 'GA',
      'city': 'Libreville',
      'lat': 0.4,
      'lon': 9.45,
    },
    {
      'country': 'Gambia',
      'code': 'GM',
      'city': 'Banjul',
      'lat': 13.45,
      'lon': -16.57,
    },
    {
      'country': 'Georgia',
      'code': 'GE',
      'city': 'Tbilisi',
      'lat': 41.68,
      'lon': 44.78,
    },
    {
      'country': 'Germany',
      'code': 'DE',
      'city': 'Berlin',
      'lat': 52.52,
      'lon': 13.38,
    },
    {
      'country': 'Ghana',
      'code': 'GH',
      'city': 'Accra',
      'lat': 5.55,
      'lon': -0.2,
    },
    {
      'country': 'Gibraltar',
      'code': 'GI',
      'city': 'Gibraltar',
      'lat': 36.13,
      'lon': -5.35,
    },
    {
      'country': 'Greece',
      'code': 'GR',
      'city': 'Athens',
      'lat': 37.98,
      'lon': 23.72,
    },
    {
      'country': 'Greenland',
      'code': 'GL',
      'city': 'Nuuk',
      'lat': 64.18,
      'lon': -51.75,
    },
    {
      'country': 'Grenada',
      'code': 'GD',
      'city': 'St. George\'s',
      'lat': 12.05,
      'lon': -61.75,
    },
    {
      'country': 'Guadeloupe',
      'code': 'GP',
      'city': 'Basse-Terre',
      'lat': 16.25,
      'lon': -61.58,
    },
    {
      'country': 'Guam',
      'code': 'GU',
      'city': 'Hagåtña',
      'lat': 13.45,
      'lon': 144.78,
    },
    {
      'country': 'Guatemala',
      'code': 'GT',
      'city': 'Guatemala City',
      'lat': 14.62,
      'lon': -90.5,
    },
    {
      'country': 'Guernsey',
      'code': 'GG',
      'city': 'St. Peter Port',
      'lat': 49.45,
      'lon': -2.55,
    },
    {
      'country': 'Guinea',
      'code': 'GN',
      'city': 'Conakry',
      'lat': 9.52,
      'lon': -13.7,
    },
    {
      'country': 'Guinea-Bissau',
      'code': 'GW',
      'city': 'Bissau',
      'lat': 11.85,
      'lon': -15.58,
    },
    {
      'country': 'Guyana',
      'code': 'GY',
      'city': 'Georgetown',
      'lat': 6.8,
      'lon': -58.15,
    },
    {
      'country': 'Haiti',
      'code': 'HT',
      'city': 'Port-au-Prince',
      'lat': 18.97,
      'lon': -72.28,
    },
    {
      'country': 'Heard Island and McDonald Islands',
      'code': 'HM',
      'city': '',
      'lat': -53.1,
      'lon': 73.52,
    },
    {
      'country': 'Holy See',
      'code': 'VA',
      'city': 'Rome',
      'lat': 41.9,
      'lon': 12.45,
    },
    {
      'country': 'Honduras',
      'code': 'HN',
      'city': 'Tegucigalpa',
      'lat': 14.05,
      'lon': -87.2,
    },
    {
      'country': 'Hong Kong',
      'code': 'HK',
      'city': 'Hong Kong',
      'lat': 22.28,
      'lon': 114.15,
    },
    {
      'country': 'Hungary',
      'code': 'HU',
      'city': 'Budapest',
      'lat': 47.47,
      'lon': 19.05,
    },
    {
      'country': 'Iceland',
      'code': 'IS',
      'city': 'Reykjavik',
      'lat': 64.13,
      'lon': -21.95,
    },
    {
      'country': 'India',
      'code': 'IN',
      'city': 'New Delhi',
      'lat': 28.67,
      'lon': 77.2,
    },
  ];
}
