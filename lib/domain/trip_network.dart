import 'charging_station.dart';
import 'routing_provider.dart';

abstract interface class LegRoutingProvider implements RoutingProvider {
  Future<(RouteOption, List<double>)?> routeWithLegs(List<GeoPoint> points);
}

abstract interface class CorridorChargingProvider
    implements ChargingStationProvider {
  Future<List<ChargingStation>> corridor(List<GeoPoint> points);
}

/// A screen owns one instance and closes it on disposal.
abstract interface class TripNetwork {
  LegRoutingProvider get routing;
  CorridorChargingProvider get chargers;
  bool get roadRoutingAvailable;
  void close();
}

typedef TripNetworkFactory = TripNetwork Function();
