import 'dart:collection';

import '../data/airport_fares.dart';
import '../data/metro_data.dart';
import '../data/segment_distances.dart';
import '../models/metro_models.dart';

enum RouteCriteria { fastest, minInterchange }

class RouteOption {
  final MetroRoute route;
  final Set<RouteCriteria> tags;
  RouteOption(this.route, this.tags);
}

class RouteFinder {
  RouteFinder._();

  /// Returns up to two distinct routes: the fastest one and the one with the
  /// fewest interchanges. If they are the same route it is returned once with
  /// both tags.
  static List<RouteOption> findRoutes(String from, String to) {
    if (from == to) return [];
    final fastest = _search(from, to, RouteCriteria.fastest);
    final minChange = _search(from, to, RouteCriteria.minInterchange);
    if (fastest == null) return [];
    if (minChange == null || minChange.signature == fastest.signature) {
      return [
        RouteOption(fastest, {
          RouteCriteria.fastest,
          RouteCriteria.minInterchange,
        }),
      ];
    }
    return [
      RouteOption(fastest, {RouteCriteria.fastest}),
      RouteOption(minChange, {RouteCriteria.minInterchange}),
    ];
  }

  static MetroRoute? bestRoute(String from, String to) =>
      _search(from, to, RouteCriteria.fastest);

  static MetroRoute? _search(String from, String to, RouteCriteria criteria) {
    final startStation = MetroData.stations[from];
    if (startStation == null || !MetroData.stations.containsKey(to)) {
      return null;
    }

    final changePenalty = criteria == RouteCriteria.fastest
        ? MetroRoute.interchangeMinutes
        : 10000.0;

    final dist = <_State, double>{};
    final prev = <_State, _State>{};
    final queue = SplayTreeSet<_QueueItem>((a, b) {
      final c = a.cost.compareTo(b.cost);
      return c != 0 ? c : a.seq.compareTo(b.seq);
    });
    var seq = 0;

    for (final line in startStation.lines) {
      final s = _State(from, line.id);
      dist[s] = 0;
      queue.add(_QueueItem(s, 0, seq++));
    }

    _State? goal;
    while (queue.isNotEmpty) {
      final item = queue.first;
      queue.remove(item);
      final cur = item.state;
      if (item.cost > (dist[cur] ?? double.infinity)) continue;
      if (cur.station == to) {
        goal = cur;
        break;
      }

      final line = MetroData.lineById(cur.lineId);
      final idx = line.stations.indexOf(cur.station);
      final neighbours = <(_State, double)>[
        if (idx > 0)
          (
            _State(line.stations[idx - 1], line.id),
            line.segmentMinutes(cur.station, line.stations[idx - 1]),
          ),
        if (idx < line.stations.length - 1)
          (
            _State(line.stations[idx + 1], line.id),
            line.segmentMinutes(cur.station, line.stations[idx + 1]),
          ),
        for (final other in MetroData.stations[cur.station]!.lines)
          if (other.id != line.id)
            (_State(cur.station, other.id), changePenalty),
      ];

      for (final (next, w) in neighbours) {
        final nd = item.cost + w;
        if (nd < (dist[next] ?? double.infinity)) {
          dist[next] = nd;
          prev[next] = cur;
          queue.add(_QueueItem(next, nd, seq++));
        }
      }
    }

    if (goal == null) return null;

    final path = <_State>[goal];
    while (prev.containsKey(path.last)) {
      path.add(prev[path.last]!);
    }
    final states = path.reversed.toList();

    final legs = <RouteLeg>[];
    var curLine = states.first.lineId;
    var curStations = <String>[states.first.station];
    for (final s in states.skip(1)) {
      if (s.lineId != curLine) {
        if (curStations.length > 1) {
          legs.add(
            RouteLeg(line: MetroData.lineById(curLine), stations: curStations),
          );
        }
        curLine = s.lineId;
        curStations = [s.station];
      } else {
        curStations.add(s.station);
      }
    }
    if (curStations.length > 1) {
      legs.add(
        RouteLeg(line: MetroData.lineById(curLine), stations: curStations),
      );
    }
    return legs.isEmpty ? null : MetroRoute(legs);
  }
}

class _State {
  final String station;
  final String lineId;
  const _State(this.station, this.lineId);

  @override
  bool operator ==(Object other) =>
      other is _State && other.station == station && other.lineId == lineId;

  @override
  int get hashCode => Object.hash(station, lineId);
}

class _QueueItem {
  final _State state;
  final double cost;
  final int seq;
  _QueueItem(this.state, this.cost, this.seq);
}

/// DMRC fare slabs (revised August 2025). As per DMRC rules, the fare
/// depends on the shortest track distance between the two stations, not on
/// the route actually taken. The Airport Express has its own fare table
/// ([airportExpressFares]); fares that aren't known are returned as null.
class FareService {
  FareService._();

  static const _slabs = <(double, int, int)>[
    // (up to km, weekday fare, Sunday / national holiday fare)
    (2, 11, 11),
    (5, 21, 11),
    (12, 32, 21),
    (21, 43, 32),
    (32, 54, 43),
    (double.infinity, 64, 54),
  ];

  static int fareForKm(double km, {bool holiday = false}) {
    for (final (limit, weekday, sunday) in _slabs) {
      if (km <= limit) return holiday ? sunday : weekday;
    }
    return _slabs.last.$2;
  }

  /// Fare between two stations, or null if it isn't known.
  ///
  /// Uses the distance slabs when the trip is possible without the Airport
  /// Express; otherwise the Airport Express fare table.
  static int? fareBetween(String from, String to, {bool holiday = false}) {
    if (from == to) return null;
    final km = _regularKm(from, to);
    if (km.isFinite) return fareForKm(km, holiday: holiday);
    return airportExpressFare(from, to);
  }

  /// Airport Express fare between two stations on that line, or null if it
  /// isn't in the table.
  static int? airportExpressFare(String from, String to) =>
      airportExpressFares[segmentKey(from, to)];

  /// Fare for a planned route, or null if it isn't known. A route that rides
  /// only the Airport Express uses its fare table; a route that mixes it with
  /// other lines returns null, since how DMRC charges those trips isn't
  /// modelled.
  static int? fareForRoute(MetroRoute route, {bool holiday = false}) {
    final airportLegs = route.legs.where((l) => l.line.id == 'airport').length;
    if (airportLegs == 0) {
      return fareBetween(route.from, route.to, holiday: holiday);
    }
    if (airportLegs == route.legs.length) {
      return airportExpressFare(route.from, route.to);
    }
    return null;
  }

  static final Map<String, double> _cache = {};
  static final Map<String, double> _cacheAny = {};

  /// Shortest distance without the Airport Express (infinite if impossible).
  static double _regularKm(String from, String to) =>
      _cache[segmentKey(from, to)] ??=
          _dijkstra(from, to, includeAirport: false) ?? double.infinity;

  /// Shortest track distance in km between two stations. The Airport Express
  /// has its own fare table, so it is only used when there is no other way to
  /// reach a station.
  static double shortestKm(String from, String to) {
    if (from == to) return 0;
    final regular = _regularKm(from, to);
    if (regular.isFinite) return regular;
    return _cacheAny[segmentKey(from, to)] ??=
        _dijkstra(from, to, includeAirport: true) ?? double.infinity;
  }

  static double? _dijkstra(
    String from,
    String to, {
    required bool includeAirport,
  }) {
    final dist = <String, double>{from: 0};
    final done = <String>{};
    final queue = SplayTreeSet<(double, String)>((a, b) {
      final c = a.$1.compareTo(b.$1);
      return c != 0 ? c : a.$2.compareTo(b.$2);
    })..add((0, from));
    while (queue.isNotEmpty) {
      final (d, s) = queue.first;
      queue.remove(queue.first);
      if (!done.add(s)) continue;
      if (s == to) return d;
      for (final line in MetroData.stations[s]!.lines) {
        if (!includeAirport && line.id == 'airport') continue;
        final i = line.stations.indexOf(s);
        for (final j in [i - 1, i + 1]) {
          if (j < 0 || j >= line.stations.length) continue;
          final n = line.stations[j];
          final nd = d + segmentDistancesKm[segmentKey(s, n)]!;
          if (nd < (dist[n] ?? double.infinity)) {
            dist[n] = nd;
            queue.add((nd, n));
          }
        }
      }
    }
    return null;
  }
}
