import 'dart:math' as math;

import 'charging_station.dart';
import 'routing_provider.dart';

GeoPoint? parseCoordinates(String text) {
  final parts = text.split(',');
  if (parts.length != 2) return null;
  final lat = double.tryParse(parts[0].trim());
  final lon = double.tryParse(parts[1].trim());
  if (lat == null ||
      lon == null ||
      !lat.isFinite ||
      !lon.isFinite ||
      lat.abs() > 90 ||
      lon.abs() > 180) {
    return null;
  }
  return GeoPoint(lat, lon);
}

double straightLineKm(GeoPoint a, GeoPoint b) {
  const radians = math.pi / 180;
  final lat = (b.latitude - a.latitude) * radians;
  final lon = (b.longitude - a.longitude) * radians;
  final h =
      math.pow(math.sin(lat / 2), 2) +
      math.cos(a.latitude * radians) *
          math.cos(b.latitude * radians) *
          math.pow(math.sin(lon / 2), 2);
  return 12742 * math.asin(math.sqrt(h.clamp(0, 1)));
}

bool matchesConnector(ChargingStation station, String connector) {
  String normalize(String value) {
    final key = value.toLowerCase().replaceAll(RegExp('[^a-z0-9]'), '');
    return switch (key) {
      'ccs2' => 'type2combo',
      'ccs1' => 'type1combo',
      _ => key,
    };
  }

  final wanted = normalize(connector);
  return wanted.isNotEmpty &&
      station.connectorTypes.any((type) => normalize(type) == wanted);
}

