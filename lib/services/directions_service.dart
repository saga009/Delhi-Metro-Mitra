import 'package:url_launcher/url_launcher.dart';

/// Opens walking directions to a metro station in Google Maps (the app if
/// installed, otherwise the browser).
class DirectionsService {
  DirectionsService._();

  /// Builds a Google Maps directions URL. The origin is left out so Maps
  /// starts from the user's current location. The destination is searched by
  /// name so Google Maps routes to the station entrance it knows about.
  static Uri walkingDirectionsUri(String station) =>
      Uri.https('www.google.com', '/maps/dir/', {
        'api': '1',
        'destination': '$station Metro Station, Delhi NCR',
        'travelmode': 'walking',
      });

  /// Opens the launcher; replace in tests.
  static Future<bool> Function(Uri) launcher = (uri) =>
      launchUrl(uri, mode: LaunchMode.externalApplication);

  /// Returns false if no app could open the link.
  static Future<bool> openWalkingDirections(String station) async {
    try {
      return await launcher(walkingDirectionsUri(station));
    } catch (_) {
      return false;
    }
  }
}
