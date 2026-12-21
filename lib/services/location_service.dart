import 'dart:async';
import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import '../models/vehicle.dart';

/// Handles GPS location updates and syncing them to the cloud server.
class LocationService {
  // Replace with your cloud server endpoint.
  static const String serverUrl = 'https://your-server.example.com/api/vehicles';

  Future<bool> checkPermission() async {
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  /// Stream of live GPS positions from the device.
  Stream<Position> livePosition() {
    const settings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10, // update every 10 metres
    );
    return Geolocator.getPositionStream(locationSettings: settings);
  }

  /// Send the latest vehicle location to the cloud server.
  Future<void> sendUpdateToServer(Vehicle vehicle) async {
    try {
      await http.post(
        Uri.parse('$serverUrl/${vehicle.id}/location'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(vehicle.toJson()),
      );
    } catch (_) {
      // Offline: update will be retried on the next GPS tick.
    }
  }

  /// Fetch all vehicles with their latest locations from the server.
  Future<List<Vehicle>> fetchVehicles() async {
    final response = await http.get(Uri.parse(serverUrl));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => Vehicle.fromJson(e)).toList();
    }
    throw Exception('Failed to load vehicles: ${response.statusCode}');
  }
}
