import 'dart:async';
import 'package:flutter/material.dart';
import '../models/vehicle.dart';
import '../services/location_service.dart';

/// Live tracking screen for one vehicle.
/// Shows the latest GPS coordinates and updates them in real time.
/// A map widget (e.g. google_maps_flutter) can be dropped into the
/// body where the coordinate card is shown.
class MapScreen extends StatefulWidget {
  final Vehicle vehicle;
  const MapScreen({super.key, required this.vehicle});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final LocationService _locationService = LocationService();
  StreamSubscription? _subscription;

  @override
  void initState() {
    super.initState();
    _startTracking();
  }

  Future<void> _startTracking() async {
    final allowed = await _locationService.checkPermission();
    if (!allowed) return;
    _subscription = _locationService.livePosition().listen((position) {
      setState(() {
        widget.vehicle.latitude = position.latitude;
        widget.vehicle.longitude = position.longitude;
        widget.vehicle.speedKmh = position.speed * 3.6; // m/s to km/h
        widget.vehicle.lastUpdated = DateTime.now();
      });
      _locationService.sendUpdateToServer(widget.vehicle);
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final v = widget.vehicle;
    return Scaffold(
      appBar: AppBar(title: Text('Tracking ${v.name}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.location_on, color: Colors.red),
                title: Text(v.numberPlate),
                subtitle: Text(
                  'Latitude: ${v.latitude.toStringAsFixed(6)}\n'
                  'Longitude: ${v.longitude.toStringAsFixed(6)}\n'
                  'Speed: ${v.speedKmh.toStringAsFixed(1)} km/h (${v.status})\n'
                  'Last updated: ${v.lastUpdated}',
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Live GPS updates appear here in real time. '
              'Connect a map widget to plot the vehicle position.',
            ),
          ],
        ),
      ),
    );
  }
}
