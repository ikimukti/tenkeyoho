import 'package:flutter/material.dart';

/// Ikon cuaca Weatherbit: kode dari JSON divalidasi pola ketat sebelum
/// jadi URL, gagal muat tampil placeholder (audit #17).
class WeatherIcon extends StatelessWidget {
  final String? icon;
  final Color? color;
  const WeatherIcon({super.key, required this.icon, this.color});

  static final _valid = RegExp(r'^[a-z][0-9]{2}[dn]$');

  @override
  Widget build(BuildContext context) {
    final code = icon ?? '';
    if (!_valid.hasMatch(code)) {
      return const SizedBox(
        height: 30,
        width: 30,
        child: Icon(Icons.cloud_outlined, size: 30),
      );
    }
    return Image.network(
      'https://www.weatherbit.io/static/img/icons/$code.png',
      height: 30,
      width: 30,
      cacheWidth: 90,
      color: color,
      errorBuilder: (context, error, stackTrace) => const SizedBox(
        height: 30,
        width: 30,
        child: Icon(Icons.cloud_outlined, size: 30),
      ),
    );
  }
}
