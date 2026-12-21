import 'package:flutter_test/flutter_test.dart';
import 'package:vehicle_tracking_app/models/vehicle.dart';

void main() {
  test('vehicle status is Moving when speed is above 1 km/h', () {
    final vehicle = Vehicle(
      id: '1',
      name: 'Truck 1',
      numberPlate: 'TS 07 AB 1234',
      latitude: 17.3850,
      longitude: 78.4867,
      speedKmh: 42,
    );
    expect(vehicle.isMoving, true);
    expect(vehicle.status, 'Moving');
  });

  test('vehicle status is Stopped when speed is 0', () {
    final vehicle = Vehicle(
      id: '2',
      name: 'Car 1',
      numberPlate: 'TS 09 CD 5678',
      latitude: 17.4065,
      longitude: 78.4772,
    );
    expect(vehicle.isMoving, false);
    expect(vehicle.status, 'Stopped');
  });
}
