import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class RoutingService {
  Future<List<LatLng>?> getRoute(List<LatLng> waypoints) async {
    if (waypoints.length < 2) return null;

    // OSRM espera: lon,lat;lon,lat;...
    final coordinates = waypoints
        .map((p) => '${p.longitude},${p.latitude}')
        .join(';');

    final url = Uri.parse(
      'https://router.project-osrm.org/route/v1/foot/$coordinates'
      '?overview=full&geometries=geojson',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode != 200) return null;

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (data['code'] != 'Ok') return null;

      final routes = data['routes'] as List;
      if (routes.isEmpty) return null;

      final geometry = routes[0]['geometry'] as Map<String, dynamic>;
      final coords = geometry['coordinates'] as List;

      // GeoJSON retorna [lon, lat], convertemos para LatLng(lat, lon)
      return coords
          .map((c) => LatLng((c as List)[1].toDouble(), c[0].toDouble()))
          .toList();
    } catch (_) {
      return null;
    }
  }
}
