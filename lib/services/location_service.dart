import 'dart:async';

import 'package:geolocator/geolocator.dart';

enum LocationIssue { serviceDisabled, denied, deniedForever, unavailable }

class LocationResult {
  final double? lat;
  final double? lng;
  final double? accuracyM;
  final LocationIssue? issue;

  const LocationResult.ok(double this.lat, double this.lng, this.accuracyM)
    : issue = null;
  const LocationResult.error(LocationIssue this.issue)
    : lat = null,
      lng = null,
      accuracyM = null;

  bool get isOk => issue == null;
}

/// Wraps geolocator: checks the location service, requests permission and
/// returns the current position (falling back to the last known one).
class LocationService {
  LocationService._();

  /// Source of the current location. Replace in tests to fake a position.
  static Future<LocationResult> Function() provider = _fromDevice;

  static Future<LocationResult> current() => provider();

  static Future<LocationResult> _fromDevice() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return const LocationResult.error(LocationIssue.serviceDisabled);
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        return const LocationResult.error(LocationIssue.deniedForever);
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.unableToDetermine) {
        return const LocationResult.error(LocationIssue.denied);
      }

      Position? pos;
      try {
        pos = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            timeLimit: Duration(seconds: 15),
          ),
        );
      } on TimeoutException {
        pos = await Geolocator.getLastKnownPosition();
      }
      if (pos == null) {
        return const LocationResult.error(LocationIssue.unavailable);
      }
      return LocationResult.ok(pos.latitude, pos.longitude, pos.accuracy);
    } catch (_) {
      // Plugin missing (e.g. tests), platform errors, etc.
      return const LocationResult.error(LocationIssue.unavailable);
    }
  }

  static Future<void> openLocationSettings() async {
    try {
      await Geolocator.openLocationSettings();
    } catch (_) {}
  }

  static Future<void> openAppSettings() async {
    try {
      await Geolocator.openAppSettings();
    } catch (_) {}
  }
}
