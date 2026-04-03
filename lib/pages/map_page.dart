import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../data/route_data.dart';
import '../services/location_service.dart';
import '../services/routing_service.dart';
import '../widgets/route_toggle_sheet.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final _locationService = LocationService();
  final _routingService = RoutingService();

  bool _showCirio = true;
  bool _showTrasladacao = false;
  bool _showUserRoute = false;
  bool _isLoadingLocation = false;

  List<LatLng>? _userRoutePoints;
  LatLng? _userLocation;

  Future<void> _toggleUserRoute() async {
    if (_showUserRoute) {
      setState(() {
        _showUserRoute = false;
        _userLocation = null;
        _userRoutePoints = null;
      });
      return;
    }

    setState(() => _isLoadingLocation = true);

    final location = await _locationService.getCurrentLocation(
      onError: (message) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message)),
          );
        }
      },
    );

    if (!mounted || location == null) {
      setState(() => _isLoadingLocation = false);
      return;
    }

    final routePoints =
        await _routingService.getRoute([location, kCatedralDaSe]);

    if (!mounted) return;

    setState(() {
      _isLoadingLocation = false;
      _userLocation = location;
      _userRoutePoints = routePoints;
      _showUserRoute = true;
    });
  }

  List<Polyline> _buildPolylines() {
    final polylines = <Polyline>[];

    if (_showCirio) {
      polylines.add(Polyline(
        points: kCirioPoints,
        color: Colors.amber.shade700,
        strokeWidth: 5,
      ));
    }

    if (_showTrasladacao) {
      polylines.add(Polyline(
        points: kTrasladacaoPoints,
        color: Colors.indigo,
        strokeWidth: 5,
      ));
    }

    if (_showUserRoute && _userLocation != null) {
      polylines.add(Polyline(
        points: _userRoutePoints ?? [_userLocation!, kCatedralDaSe],
        color: Colors.green.shade700,
        strokeWidth: 4,
        pattern: _userRoutePoints == null
            ? const StrokePattern.dotted()
            : const StrokePattern.solid(),
      ));
    }

    return polylines;
  }

  List<Marker> _buildMarkers() {
    final markers = <Marker>[
      Marker(
        point: kCatedralDaSe,
        width: 40,
        height: 40,
        child: const Tooltip(
          message: 'Catedral da Sé',
          child: Icon(Icons.church, color: Colors.red, size: 36),
        ),
      ),
      Marker(
        point: kPracaDaBasilica,
        width: 40,
        height: 40,
        child: const Tooltip(
          message: 'Basílica de Nazaré',
          child: Icon(Icons.church, color: Colors.deepPurple, size: 36),
        ),
      ),
    ];

    if (_showUserRoute && _userLocation != null) {
      markers.add(Marker(
        point: _userLocation!,
        width: 40,
        height: 40,
        child: const Tooltip(
          message: 'Sua localização',
          child: Icon(Icons.person_pin_circle, color: Colors.green, size: 36),
        ),
      ));
    }

    return markers;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Círio de Nazaré'),
        centerTitle: true,
      ),
      body: FlutterMap(
        options: const MapOptions(
          initialCenter: kCatedralDaSe,
          initialZoom: 14.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.cirio_app',
          ),
          PolylineLayer(polylines: _buildPolylines()),
          MarkerLayer(markers: _buildMarkers()),
        ],
      ),
      bottomSheet: RouteToggleSheet(
        showCirio: _showCirio,
        showTrasladacao: _showTrasladacao,
        showUserRoute: _showUserRoute,
        isLoadingLocation: _isLoadingLocation,
        onToggleCirio: () => setState(() => _showCirio = !_showCirio),
        onToggleTrasladacao: () =>
            setState(() => _showTrasladacao = !_showTrasladacao),
        onToggleUserRoute: _toggleUserRoute,
      ),
    );
  }
}
