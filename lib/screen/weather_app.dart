import 'package:flutter/material.dart';
import 'package:tenkoyoho2/widget/weather_icon.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:tenkoyoho2/model/data/static_data.dart';
import 'package:tenkoyoho2/screen/weather_detail/weather_detail_screen.dart';
import 'package:tenkoyoho2/screen/weather_search/weather_search_screen.dart';
import 'package:tenkoyoho2/screen/weather_user_viewmodel.dart';
import 'package:tenkoyoho2/screen/weather_viewmodel.dart';
import 'package:tenkoyoho2/service/location_service.dart';
import 'package:tenkoyoho2/widget/navigation_drawer.dart';
import 'package:tenkoyoho2/widget/weather_state_view.dart';

class WeatherAppScreen extends StatefulWidget {
  const WeatherAppScreen({Key? key}) : super(key: key);
  static const String route = '/';

  @override
  State<WeatherAppScreen> createState() => _WeatherAppScreenState();
}

class _WeatherAppScreenState extends State<WeatherAppScreen> {
  final String _navIndex = '/';
  LocationService locationService = LocationService();
  double latitude = 0.0;
  double longitude = 0.0;
  String? address = '';
  double accuracy = 0.0;
  double altitude = 0.0;
  double speed = 0.0;
  double speedAccuracy = 0.0;
  double heading = 0.0;
  DateTime? timestamp = DateTime.now();
  String? name = '';
  String? street = '';
  String? isoCountryCode = '';
  String? country = '';
  String? postalCode = '';
  String? administrativeArea = '';
  String? subAdministrativeArea = '';
  String? locality = '';
  String? subLocality = '';
  String? thoroughfare = '';
  String? subThoroughfare = '';
  // int _currentPage = 0;
  String bgImg = StaticData.defaultBackground;
  String? _locationError;
  // final double? _currentLeadingWidth = 100;
  bool search = false;
  @override
  initState() {
    super.initState();
    // Daftar kota tidak butuh lokasi: muat langsung (issue #5).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Provider.of<WeatherViewModel>(context, listen: false)
            .getAllWeathers();
      }
    });
    _startLocation();
  }

  void _startLocation() {
    locationService.locationStream.listen(
      (userLocation) {
        latitude = userLocation.latitude;
        longitude = userLocation.longitude;
        if (mounted) {
          Provider.of<WeatherUserViewModel>(context, listen: false)
              .getWeathers(latitude, longitude);
        }
      },
      onError: (Object e) {
        if (mounted) {
          setState(() {
            _locationError =
                'Lokasi tidak tersedia (izin/GPS). Aktifkan lokasi lalu coba lagi.';
          });
        }
      },
    );
  }

  void _retry() {
    setState(() => _locationError = null);
    Provider.of<WeatherViewModel>(context, listen: false).getAllWeathers();
    if (latitude != 0.0 || longitude != 0.0) {
      Provider.of<WeatherUserViewModel>(context, listen: false)
          .getWeathers(latitude, longitude);
    } else {
      locationService.dispose();
      locationService = LocationService();
      _startLocation();
    }
  }

  @override
  void dispose() {
    locationService.dispose();
    super.dispose();
  }

  // @override
  // void didChangeDependencies() {

  // }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    final weatherViewModel = Provider.of<WeatherViewModel>(context);
    // Widget body(WeatherViewModel weatherViewModel) {
    //   final isLoading = weatherViewModel.state == WeatherViewState.loading;
    //   final isError = weatherViewModel.state == WeatherViewState.error;
    //   final isLoaded = weatherViewModel.state == WeatherViewState.loaded;
    //   final isIdle = weatherViewModel.state == WeatherViewState.idle;

    //   if (isLoading) {
    //     return Center(
    //       child: CircularProgressIndicator(),
    //     );
    //   } else if (isError) {
    //     return Center(
    //       child: Text('Error'),
    //     );
    //   } else if (isLoaded) {
    //     return _buildWeatherList(weatherViewModel);
    //   } else if (isIdle) {
    //     return Center(
    //       child: Text('Idle'),
    //     );
    //   }
    // }
    final weatherUserViewModel = Provider.of<WeatherUserViewModel>(context);
    if (_locationError != null &&
        (weatherUserViewModel.weathers.data?.isEmpty ?? true)) {
      return WeatherErrorView(message: _locationError!, onRetry: _retry);
    }
    if (weatherUserViewModel.state == WeatherUserViewState.error &&
        (weatherUserViewModel.weathers.data?.isEmpty ?? true)) {
      return WeatherErrorView(
        message: weatherUserViewModel.errorMessage ?? 'Gagal memuat cuaca.',
        onRetry: _retry,
      );
    }
    if (weatherViewModel.state == WeatherViewState.error &&
        weatherViewModel.weathers.isEmpty) {
      return WeatherErrorView(
        message: weatherViewModel.errorMessage ?? 'Gagal memuat cuaca.',
        onRetry: _retry,
      );
    }
    final userData = weatherUserViewModel.weathers.data;
    if (userData == null || userData.isEmpty) {
      return const WeatherLoadingView();
    }
    final today = userData.first;
    bgImg = StaticData.backgroundFor(
      code: today.weather?.code,
      description: today.weather?.description,
    );
    double? widthWindSpd = 0;
    if ((today.windSpd ?? 0) > 0) {
      widthWindSpd = (today.windSpd ?? 0).toDouble();
      if (widthWindSpd! > 50) {
        widthWindSpd = 50;
      }
    }
    double? widthHumidity = 0;
    if ((today.rh ?? 0) > 0) {
      widthHumidity = (today.rh ?? 0) / 100 * 50;
      if (widthHumidity > 50) {
        widthHumidity = 50;
      }
    }
    double? widthVis = 0;
    if ((today.vis ?? 0) > 0) {
      widthVis = (today.vis ?? 0).toDouble();
      if (widthVis! > 50) {
        widthVis = 50;
      }
    }

    return Scaffold(
      key: _scaffoldKey,
      endDrawer: NavigationDrawerWidget(navIndex: _navIndex),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(''),
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leadingWidth: 100,
        elevation: 0,
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            IconButton(
              tooltip: 'Cuaca lokasi saya',
              icon: const Icon(
                Icons.my_location,
                color: Colors.white,
                size: 25,
              ),
              onPressed: () {
                if (_navIndex != '/') {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    WeatherAppScreen.route,
                    (route) => false,
                  );
                }
              },
            ),
            IconButton(
              tooltip: 'Cari kota',
              icon: const Icon(
                Icons.search,
                color: Colors.white,
                size: 25,
              ),
              onPressed: () {
                if (_navIndex != '/weather_search') {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    WeatherSearchScreen.route,
                    (route) => false,
                  );
                }
              },
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Muat ulang cuaca',
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            onPressed: _retry,
            icon: const Icon(Icons.refresh, color: Colors.white, size: 25),
          ),
          IconButton(
            tooltip: 'Menu',
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
            icon: SvgPicture.asset(
              'assets/menu.svg',
              height: 30,
              width: 30,
              color: Colors.white,
            ),
          )
        ],
      ),
      // ignore: avoid_unnecessary_containers
      body: Container(
        child: Stack(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 100),
              child: Image.asset(
                bgImg,
                fit: BoxFit.cover,
                height: double.infinity,
                width: double.infinity,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.4),
                    Colors.black.withOpacity(0.2),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 90,
                            ),
                            Text(
                              '${weatherUserViewModel.weathers.cityName}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.lato(
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '${weatherUserViewModel.weathers.timezone}',
                              style: GoogleFonts.lato(
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            )
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${today.temp}°',
                              style: GoogleFonts.lato(
                                fontSize: 85,
                                fontWeight: FontWeight.w300,
                                color: Colors.white,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    WeatherIcon(icon: today.weather?.icon),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      '${today.weather?.description ?? ''}',
                                      style: GoogleFonts.lato(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w300,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                                Semantics(
                                  button: true,
                                  label: 'Lihat detail cuaca',
                                  child: InkWell(
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      WeatherDetailScreen.route,
                                      arguments: weatherUserViewModel.weathers,
                                    );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 20),
                                    child: Row(
                                      children: [
                                        Text(
                                          'Details',
                                          style: GoogleFonts.lato(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        const Icon(
                                          Icons.arrow_forward_ios,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ],
                                    ),
                                  ),
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.white,
                            width: 0.3,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 0, 10, 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                Text(
                                  'Wind',
                                  style: GoogleFonts.lato(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  '${(today.windSpd ?? 0)}',
                                  style: GoogleFonts.lato(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'm/s',
                                  style: GoogleFonts.lato(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Stack(
                                  children: [
                                    Container(
                                      height: 5,
                                      width: 50,
                                      color: Colors.white70,
                                    ),
                                    Container(
                                      height: 5,
                                      width: widthWindSpd,
                                      color: Colors.blueAccent,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  'Humidity',
                                  style: GoogleFonts.lato(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  '${today.rh}',
                                  style: GoogleFonts.lato(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  '%',
                                  style: GoogleFonts.lato(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Stack(
                                  children: [
                                    Container(
                                      height: 5,
                                      width: 50,
                                      color: Colors.white70,
                                    ),
                                    Container(
                                      height: 5,
                                      width: widthHumidity,
                                      color: Colors.greenAccent,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  'Visibility',
                                  style: GoogleFonts.lato(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  '${today.vis}',
                                  style: GoogleFonts.lato(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'km',
                                  style: GoogleFonts.lato(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Stack(
                                  children: [
                                    Container(
                                      height: 5,
                                      width: 50,
                                      color: Colors.white70,
                                    ),
                                    Container(
                                      height: 5,
                                      width: widthVis,
                                      color: Colors.yellowAccent,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
