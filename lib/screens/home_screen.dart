import 'package:flutter/material.dart';
import '../models/vehicle.dart';
import 'map_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Sample vehicles. In production these come from the cloud server
  // through LocationService.fetchVehicles().
  final List<Vehicle> _vehicles = [
    Vehicle(
      id: '1',
      name: 'Truck 1',
      numberPlate: 'TS 07 AB 1234',
      latitude: 17.3850,
      longitude: 78.4867,
      speedKmh: 42,
    ),
    Vehicle(
      id: '2',
      name: 'Car 1',
      numberPlate: 'TS 09 CD 5678',
      latitude: 17.4065,
      longitude: 78.4772,
      speedKmh: 0,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vehicle Tracking')),
      body: ListView.builder(
        itemCount: _vehicles.length,
        itemBuilder: (context, index) {
          final vehicle = _vehicles[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Icon(
                vehicle.isMoving ? Icons.local_shipping : Icons.directions_car,
                color: vehicle.isMoving ? Colors.green : Colors.grey,
              ),
              title: Text('${vehicle.name} (${vehicle.numberPlate})'),
              subtitle: Text(
                '${vehicle.status} • ${vehicle.speedKmh.toStringAsFixed(0)} km/h\n'
                'Lat ${vehicle.latitude.toStringAsFixed(4)}, '
                'Lng ${vehicle.longitude.toStringAsFixed(4)}',
              ),
              isThreeLine: true,
              trailing: const Icon(Icons.map),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MapScreen(vehicle: vehicle),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
