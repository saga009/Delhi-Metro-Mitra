import 'package:flutter/material.dart';

import '../data/segment_distances.dart';

/// A metro line (or a branch of one). Branches share the colour and name of
/// their parent line but are modelled as separate station sequences.
class MetroLine {
  final String id;
  final String name;
  final Color color;
  final List<String> stations;

  /// Average running speed between stations in km/h, excluding stops.
  /// Calibrated so a typical 1.2 km hop takes ~2.2 min including the stop,
  /// i.e. a commercial speed of ~33 km/h on regular lines.
  final double runningSpeedKmh;

  /// Time spent stopped at each station (doors open/close), in minutes.
  static const double dwellMinutes = 0.5;

  /// First / last train departure from the terminal stations (24h, "HH:mm").
  final String firstTrain;
  final String lastTrain;

  const MetroLine({
    required this.id,
    required this.name,
    required this.color,
    required this.stations,
    this.runningSpeedKmh = 43,
    this.firstTrain = '05:30',
    this.lastTrain = '23:00',
  });

  /// Minutes to travel between neighbouring stations [a] and [b], including
  /// the stop at the next station.
  double segmentMinutes(String a, String b) =>
      segmentDistancesKm[segmentKey(a, b)]! / runningSpeedKmh * 60 +
      dwellMinutes;

  /// Minutes from station index [from] to station index [to] along this line.
  double minutesBetween(int from, int to) {
    final lo = from < to ? from : to;
    final hi = from < to ? to : from;
    var total = 0.0;
    for (var i = lo + 1; i <= hi; i++) {
      total += segmentMinutes(stations[i - 1], stations[i]);
    }
    return total;
  }

  String get startTerminal => stations.first;
  String get endTerminal => stations.last;
}

class Station {
  final String name;
  final List<MetroLine> lines;
  final double lat;
  final double lng;

  const Station({
    required this.name,
    required this.lines,
    required this.lat,
    required this.lng,
  });

  bool get isInterchange => uniqueLineNames.length > 1;

  /// Line names without duplicates (branches collapse into their parent line).
  List<String> get uniqueLineNames =>
      lines.map((l) => l.name).toSet().toList(growable: false);
}

/// One continuous ride on a single line.
class RouteLeg {
  final MetroLine line;
  final List<String> stations; // inclusive of boarding and alighting station

  const RouteLeg({required this.line, required this.stations});

  String get from => stations.first;
  String get to => stations.last;
  int get stops => stations.length - 1;

  /// Riding time of this leg in minutes, from the track distance.
  double get minutes {
    var total = 0.0;
    for (var i = 1; i < stations.length; i++) {
      total += line.segmentMinutes(stations[i - 1], stations[i]);
    }
    return total;
  }

  /// Track distance of this leg in km.
  double get km {
    var total = 0.0;
    for (var i = 1; i < stations.length; i++) {
      total += segmentDistancesKm[segmentKey(stations[i - 1], stations[i])]!;
    }
    return total;
  }

  /// Direction of travel expressed as the terminal the train is heading to.
  String get towards {
    final i = line.stations.indexOf(from);
    final j = line.stations.indexOf(to);
    return j > i ? line.endTerminal : line.startTerminal;
  }
}

class MetroRoute {
  final List<RouteLeg> legs;
  static const double interchangeMinutes = 6;

  const MetroRoute(this.legs);

  String get from => legs.first.from;
  String get to => legs.last.to;
  int get interchanges => legs.length - 1;
  int get stationCount => legs.fold(0, (s, l) => s + l.stops);
  double get km => legs.fold(0.0, (s, l) => s + l.km);
  int get minutes =>
      (legs.fold(0.0, (s, l) => s + l.minutes) +
              interchanges * interchangeMinutes)
          .round();

  String get linesLabel {
    final names = <String>[];
    for (final l in legs) {
      if (names.isEmpty || names.last != l.line.name) names.add(l.line.name);
    }
    return names.join(' + ');
  }

  String get signature =>
      legs.map((l) => '${l.line.id}:${l.from}>${l.to}').join('|');
}
