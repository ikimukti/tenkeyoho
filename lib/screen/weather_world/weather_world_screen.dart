import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:tenkoyoho2/model/data/static_data.dart';
import 'package:tenkoyoho2/screen/weather_app.dart';
import 'package:tenkoyoho2/screen/weather_search/weather_search_screen.dart';
import 'package:tenkoyoho2/screen/weather_world/weather_world_viewmodel.dart';
import 'package:tenkoyoho2/widget/navigation_drawer.dart';
import 'package:tenkoyoho2/widget/single_weather_world.dart';
import 'package:tenkoyoho2/widget/slider_dot.dart';
import 'package:tenkoyoho2/widget/weather_state_view.dart';

class WeatherWorldScreen extends StatefulWidget {
  const WeatherWorldScreen({Key? key}) : super(key: key);
  static const String route = '/weather_world';

  @override
  State<WeatherWorldScreen> createState() => _WeatherWorldScreenState();
}

class _WeatherWorldScreenState extends State<WeatherWorldScreen> {
  final String _navIndex = '/weather_world';
  int _currentPage = 0;
  String bgImg = StaticData.defaultBackground;
  bool add = true;

  _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  @override
  void didChangeDependencies() {
    if (add) {
      super.didChangeDependencies();
      WidgetsBinding.instance.addPostFrameCallback(
        (_) {
          Provider.of<WeatherWorldViewModel>(context, listen: false)
              .getAllWeathers();
        },
      );
      add = false;
    }
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final WeatherWorldViewModel weatherViewModel =
        Provider.of<WeatherWorldViewModel>(context);
    if (weatherViewModel.state == WeatherWorldViewState.error &&
        weatherViewModel.weathers.isEmpty) {
      return WeatherErrorView(
        message: weatherViewModel.errorMessage ?? 'Gagal memuat cuaca.',
        onRetry: () => weatherViewModel.getAllWeathers(),
      );
    }
    if (weatherViewModel.weathers.isEmpty) {
      return const WeatherLoadingView();
    }
    final page = _currentPage.clamp(0, weatherViewModel.weathers.length - 1);
    final pageData = weatherViewModel.weathers[page].data;
    bgImg = StaticData.backgroundFor(
      code: (pageData != null && pageData.isNotEmpty)
          ? pageData.first.weather?.code
          : null,
      description: (pageData != null && pageData.isNotEmpty)
          ? pageData.first.weather?.description
          : null,
    );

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
            onPressed: () => weatherViewModel.getAllWeathers(),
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
                // 'assets/ModerateRain.jpg',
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
              margin: const EdgeInsets.only(top: 100, left: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      for (int index = 0;
                          index < weatherViewModel.weathers.length;
                          index++)
                        if (index == _currentPage)
                          SliderDotWidget(
                            isActive: true,
                          )
                        else
                          SliderDotWidget(
                            isActive: false,
                          ),
                    ],
                  ),
                ],
              ),
            ),
            PageView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: weatherViewModel.weathers.length,
              onPageChanged: _onPageChanged,
              itemBuilder: (context, index) {
                return SingleWeatherWorldWidget(
                  index: index,
                );
              },
            ),
            // TransformerPageView(
            //   scrollDirection: Axis.horizontal,
            //   itemCount: weatherLocations.length,
            //   transformer: ScaleAndFadeTransformer(),
            //   viewportFraction: 0.8,
            //   onPageChanged: _onPageChanged,
            //   itemBuilder: (context, index) {
            //       index: index,
            //     );
            //   },
            // ),
          ],
        ),
      ),
    );
  }
}
