# Vehicle Tracking Application

A cross-platform Flutter application for real-time GPS vehicle tracking and monitoring.

## Features
- Live vehicle location on a map view (latitude/longitude updates)
- Vehicle list with status (moving / stopped)
- Last-updated time for each vehicle
- Clean mobile interface focused on live location visibility
- Designed to integrate with cloud servers for dependable device updates

## Tech Stack
- Flutter (Dart)
- GPS location services
- Cloud server integration (REST API ready)

## Project Structure
```
lib/
  main.dart            App entry point
  models/vehicle.dart  Vehicle model
  services/location_service.dart  GPS + cloud update service
  screens/home_screen.dart        Vehicle list screen
  screens/map_screen.dart         Live tracking screen
```

## How to Run
```bash
flutter pub get
flutter run
```

## Author
Gubba Jagadeesh — B.Tech CSE (Artificial Intelligence), Parul University (2026)
GitHub: https://github.com/Jagadeesh1926
