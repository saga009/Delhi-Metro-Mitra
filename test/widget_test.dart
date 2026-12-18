import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';

import 'package:delhi_metro_mitra/data/metro_data.dart';
import 'package:delhi_metro_mitra/data/segment_distances.dart';
import 'package:delhi_metro_mitra/data/station_coordinates.dart';
import 'package:delhi_metro_mitra/main.dart';
import 'package:delhi_metro_mitra/models/metro_models.dart';
import 'package:delhi_metro_mitra/services/route_finder.dart';

void main() {
  test('every station on every line exists in the station map', () {
    for (final line in MetroData.lines) {
      for (final s in line.stations) {
        expect(MetroData.stations.containsKey(s), isTrue, reason: s);
      }
    }
  });

  test('Moti Bagh to Anand Vihar ISBT is a direct Pink Line ride', () {
    final routes = RouteFinder.findRoutes('Moti Bagh', 'Anand Vihar ISBT');
    expect(routes, isNotEmpty);
    final minChange = routes.last.route;
    expect(minChange.interchanges, 0);
    expect(minChange.legs.single.line.id, 'pink');
  });

  test('routes exist between distant stations on different lines', () {
    final r = RouteFinder.bestRoute('Rithala', 'Noida Electronic City');
    expect(r, isNotNull);
    expect(r!.interchanges, greaterThan(0));
    expect(FareService.fareForRoute(r), greaterThan(30));
  });

  testWidgets('home dashboard renders', (tester) async {
    await tester.pumpWidget(const MetroApp());
    expect(find.text('Find Route'), findsOneWidget);
    // No station is pre-selected.
    expect(find.text('Choose origin station'), findsOneWidget);
    expect(find.text('Choose destination station'), findsOneWidget);
  });

  test('every station has real coordinates inside Delhi NCR', () {
    for (final s in MetroData.stations.values) {
      expect(stationCoordinates.containsKey(s.name), isTrue, reason: s.name);
      expect(s.lat, inInclusiveRange(28.30, 28.80), reason: s.name);
      expect(s.lng, inInclusiveRange(76.85, 77.50), reason: s.name);
    }
  });

  test('neighbouring stations are a plausible distance apart', () {
    double km(Station a, Station b) {
      const r = 6371.0;
      final dLat = (b.lat - a.lat) * math.pi / 180;
      final dLng = (b.lng - a.lng) * math.pi / 180;
      final h =
          math.pow(math.sin(dLat / 2), 2) +
          math.cos(a.lat * math.pi / 180) *
              math.cos(b.lat * math.pi / 180) *
              math.pow(math.sin(dLng / 2), 2);
      return 2 * r * math.asin(math.sqrt(h));
    }

    for (final line in MetroData.lines) {
      final maxKm = line.id == 'airport' ? 9.0 : 4.0;
      for (var i = 1; i < line.stations.length; i++) {
        final a = MetroData.stations[line.stations[i - 1]]!;
        final b = MetroData.stations[line.stations[i]]!;
        expect(
          km(a, b),
          inInclusiveRange(0.3, maxKm),
          reason: '${line.id}: ${a.name} -> ${b.name}',
        );
      }
    }
  });

  test('every neighbouring station pair has a track distance', () {
    for (final line in MetroData.lines) {
      for (var i = 1; i < line.stations.length; i++) {
        final key = segmentKey(line.stations[i - 1], line.stations[i]);
        expect(segmentDistancesKm[key], isNotNull, reason: key);
        expect(
          segmentDistancesKm[key],
          inInclusiveRange(0.3, 9.0),
          reason: key,
        );
      }
    }
  });

  test('fare uses the shortest track distance between stations', () {
    // Neighbouring stations: shortest distance is the single segment.
    expect(
      FareService.shortestKm('Rajiv Chowk', 'New Delhi'),
      segmentDistancesKm[segmentKey('Rajiv Chowk', 'New Delhi')],
    );
    expect(FareService.fareBetween('Rajiv Chowk', 'New Delhi'), 11);
    // Distance is symmetric and the fare doesn't depend on direction.
    expect(
      FareService.shortestKm('Rithala', 'Vaishali'),
      FareService.shortestKm('Vaishali', 'Rithala'),
    );
    // Fare is never more than the fare for the route actually taken.
    final route = RouteFinder.bestRoute('Rithala', 'Noida Electronic City')!;
    expect(
      FareService.shortestKm('Rithala', 'Noida Electronic City'),
      lessThanOrEqualTo(route.km + 1e-9),
    );
    // Airport Express-only stations are still reachable.
    expect(FareService.shortestKm('New Delhi', 'Delhi Aerocity'), lessThan(20));
  });

  test('journey times follow track distance', () {
    final yellow = MetroData.lineById('yellow');
    // A longer hop takes longer than a short one on the same line.
    expect(
      yellow.segmentMinutes('Ghitorni', 'Arjan Garh'),
      greaterThan(yellow.segmentMinutes('Rajiv Chowk', 'Patel Chowk')),
    );
    // Direct Yellow Line ride, Rajiv Chowk to Gurugram: roughly 45-55 min.
    final r = RouteFinder.bestRoute(
      'Rajiv Chowk',
      'Millennium City Centre Gurugram',
    )!;
    expect(r.interchanges, 0);
    expect(r.minutes, inInclusiveRange(45, 55));
    // Airport Express, New Delhi to Dwarka Sector 21: roughly 18-25 min.
    final airport = MetroData.lineById('airport');
    expect(
      airport.minutesBetween(0, airport.stations.indexOf('Dwarka Sector 21')),
      inInclusiveRange(18, 25),
    );
  });

  test('Airport Express uses its own fare table', () {
    // Confirmed fares from the table.
    expect(FareService.fareBetween('New Delhi', 'IGI Airport (T3)'), 64);
    expect(
      FareService.fareBetween('Yashobhoomi Dwarka Sector 25', 'New Delhi'),
      75,
    );
    // A pair missing from the table is unknown, not guessed.
    expect(FareService.fareBetween('New Delhi', 'Delhi Aerocity'), isNull);
    // Stations reachable without the Airport Express use the slabs, even if
    // they are Airport Express stations (New Delhi, Dwarka Sector 21).
    expect(FareService.fareBetween('New Delhi', 'Dwarka Sector 21'), 64);
    // A planned route that rides only the Airport Express uses the table.
    final airportOnly = RouteFinder.bestRoute('New Delhi', 'IGI Airport (T3)')!;
    expect(FareService.fareForRoute(airportOnly), 64);
    // A route mixing the Airport Express with other lines is unknown.
    final mixed = RouteFinder.bestRoute('Kashmere Gate', 'Dwarka Sector 21')!;
    expect(mixed.legs.any((l) => l.line.id == 'airport'), isTrue);
    expect(mixed.legs.any((l) => l.line.id != 'airport'), isTrue);
    expect(FareService.fareForRoute(mixed), isNull);
  });
}
