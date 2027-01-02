import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:searchfield/searchfield.dart';
import 'package:tenkoyoho2/model/data/static_data.dart';
import 'package:tenkoyoho2/screen/weather_app.dart';
import 'package:tenkoyoho2/screen/weather_search/weather_result_screen.dart';
import 'package:tenkoyoho2/widget/navigation_drawer.dart';

class WeatherSearchScreen extends StatefulWidget {
  const WeatherSearchScreen({Key? key}) : super(key: key);
  static const String route = '/weather_search';

  @override
  State<WeatherSearchScreen> createState() => _WeatherSearchScreenState();
}

class _WeatherSearchScreenState extends State<WeatherSearchScreen> {
  final String _navIndex = '/weather_search';
  Map? _selectedCity;
  String? _errorText;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_invalidateSelectionIfEdited);
  }

  void _invalidateSelectionIfEdited() {
    // Teks diubah sesudah memilih: pilihan lama batal, jangan
    // diam-diam mencari kota lama (issue #12).
    if (_selectedCity != null &&
        _searchController.text !=
            '${_selectedCity!['country']} - ${_selectedCity!['city']}') {
      setState(() {
        _selectedCity = null;
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  List<Map> country = StaticData.country;
  String? selectedCountry;
  @override
  Widget build(BuildContext context) {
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
              height: MediaQuery.of(context).size.height,
              duration: const Duration(milliseconds: 100),
              child: Image.asset(
                'assets/sunny.jpg',
                fit: BoxFit.cover,
                height: double.infinity,
                width: double.infinity,
              ),
            ),
            SingleChildScrollView(
              child: Container(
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
            ),
            Container(
              padding: const EdgeInsets.only(top: 50),
              child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Text(
                            'Select a City of Country',
                            style: GoogleFonts.lato(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 20,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: SearchField<Map>(
                            controller: _searchController,
                            maxSuggestionsInViewPort: 5,
                            searchInputDecoration: SearchInputDecoration(
                              hintText: 'Search City',
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Colors.blueAccent,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Colors.blueAccent,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onSuggestionTap: (value) {
                              setState(() {
                                _selectedCity = value.item;
                                _errorText = null;
                              });
                            },
                            suggestions: country
                                .map(
                                  (e) => SearchFieldListItem<Map>(
                                    e['country'] + ' - ' + e['city'],
                                    item: e,
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                        Text(
                          _selectedCity == null
                              ? 'Belum ada kota dipilih'
                              : 'Dipilih: ${_selectedCity!['city']}, ${_selectedCity!['country']}',
                          style: const TextStyle(color: Colors.white),
                        ),
                        if (_errorText != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              _errorText!,
                              style: const TextStyle(color: Colors.yellow),
                            ),
                          ),
                        ElevatedButton(
                          onPressed: () {
                            if (_selectedCity == null) {
                              setState(() {
                                _errorText =
                                    'Pilih kota dari saran terlebih dahulu.';
                              });
                              return;
                            }
                            Navigator.pushNamed(
                              context,
                              WeatherResultScreen.route,
                              arguments: _selectedCity,
                            );
                          },
                          child: Text(
                            'Get Weather',
                            style: GoogleFonts.lato(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
