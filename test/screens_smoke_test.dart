import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:delhi_metro_mitra/screens/alerts_screen.dart';
import 'package:delhi_metro_mitra/screens/facilities_screen.dart';
import 'package:delhi_metro_mitra/screens/fare_calculator_screen.dart';
import 'package:delhi_metro_mitra/screens/home_screen.dart';
import 'package:delhi_metro_mitra/screens/info_screens.dart';
import 'package:delhi_metro_mitra/screens/metro_map_screen.dart';
import 'package:delhi_metro_mitra/screens/nearby_stations_screen.dart';
import 'package:delhi_metro_mitra/screens/route_details_screen.dart';
import 'package:delhi_metro_mitra/screens/route_results_screen.dart';
import 'package:delhi_metro_mitra/screens/route_search_screen.dart';
import 'package:delhi_metro_mitra/screens/settings_screen.dart';
import 'package:delhi_metro_mitra/screens/station_gates_screen.dart';
import 'package:delhi_metro_mitra/screens/station_info_screen.dart';
import 'package:delhi_metro_mitra/screens/train_timings_screen.dart';
import 'package:delhi_metro_mitra/services/directions_service.dart';
import 'package:delhi_metro_mitra/services/location_service.dart';
import 'package:delhi_metro_mitra/services/route_finder.dart';
import 'package:delhi_metro_mitra/state/app_state.dart';
import 'package:delhi_metro_mitra/theme/app_theme.dart';

void main() {
  setUp(() {
    DirectionsService.launcher = (_) async => true;
    // Fake GPS fix close to Dilli Haat - INA.
    LocationService.provider = () async =>
        const LocationResult.ok(28.5755, 77.2090, 12);
  });

  final screens = <String, Widget Function()>{
    'home': () => const HomeShell(),
    'route search': () => const RouteSearchScreen(),
    'route results': () =>
        const RouteResultsScreen(from: 'Rithala', to: 'Noida Electronic City'),
    'route details': () => RouteDetailsScreen(
      route: RouteFinder.bestRoute('Rithala', 'Noida Electronic City')!,
    ),
    'station info': () => const StationInfoScreen(),
    'station gates': () =>
        const StationGatesScreen(station: 'Dilli Haat - INA'),
    'facilities': () => const FacilitiesScreen(),
    'metro map': () => const MetroMapScreen(),
    'fare': () => const FareCalculatorScreen(),
    'timings': () => const TrainTimingsScreen(),
    'nearby': () => const NearbyStationsScreen(),
    'alerts': () => const AlertsScreen(),
    'settings': () => const SettingsScreen(),
    'tourist': () => const TouristPlacesScreen(),
    'banned': () => const BannedItemsScreen(),
  };

  for (final lang in AppLanguage.values) {
    for (final e in screens.entries) {
      testWidgets('${e.key} renders without errors on a phone (${lang.code})', (
        tester,
      ) async {
        AppState.instance.language = lang;
        addTearDown(() => AppState.instance.language = AppLanguage.en);
        tester.view.physicalSize = const Size(1080, 2340);
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MaterialApp(theme: AppTheme.light, home: e.value()),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('nearby uses GPS location to pick the nearest station', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const NearbyStationsScreen()),
    );
    await tester.pumpAndSettle();
    expect(find.text('Using your current location'), findsOneWidget);
    expect(find.text('Dilli Haat - INA'), findsOneWidget);
  });

  testWidgets('nearby falls back to a station when permission is denied', (
    tester,
  ) async {
    LocationService.provider = () async =>
        const LocationResult.error(LocationIssue.denied);
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const NearbyStationsScreen()),
    );
    await tester.pumpAndSettle();
    expect(find.text('Location permission was denied.'), findsOneWidget);
    expect(find.text('SHOWING STATIONS NEAR'), findsOneWidget);
  });

  testWidgets('Get Directions opens Google Maps walking directions', (
    tester,
  ) async {
    Uri? opened;
    DirectionsService.launcher = (uri) async {
      opened = uri;
      return true;
    };
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const NearbyStationsScreen()),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Directions'));
    await tester.pump();
    expect(opened?.host, 'www.google.com');
    expect(opened?.path, '/maps/dir/');
    expect(opened?.queryParameters['travelmode'], 'walking');
    expect(
      opened?.queryParameters['destination'],
      'Dilli Haat - INA Metro Station, Delhi NCR',
    );
  });

  testWidgets('Get Directions shows a message when Maps cannot open', (
    tester,
  ) async {
    DirectionsService.launcher = (_) async => false;
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const NearbyStationsScreen()),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Directions'));
    await tester.pump();
    expect(find.text('Could not open Google Maps'), findsOneWidget);
  });

  testWidgets('Station Info Get Directions targets that station', (
    tester,
  ) async {
    Uri? opened;
    DirectionsService.launcher = (uri) async {
      opened = uri;
      return true;
    };
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const StationInfoScreen(station: 'Rajiv Chowk'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Get Directions'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Directions'));
    await tester.pump();
    expect(
      opened?.queryParameters['destination'],
      'Rajiv Chowk Metro Station, Delhi NCR',
    );
  });

  testWidgets('Route Details gives directions to the boarding station', (
    tester,
  ) async {
    Uri? opened;
    DirectionsService.launcher = (uri) async {
      opened = uri;
      return true;
    };
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: RouteDetailsScreen(
          route: RouteFinder.bestRoute('Rithala', 'Noida Electronic City')!,
        ),
      ),
    );
    await tester.pumpAndSettle();
    final button = find.text('Directions to Rithala');
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pump();
    expect(
      opened?.queryParameters['destination'],
      'Rithala Metro Station, Delhi NCR',
    );
  });
}
