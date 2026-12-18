import 'package:flutter/material.dart';

import '../data/metro_data.dart';
import '../data/segment_distances.dart';
import '../l10n/strings.dart';
import '../models/metro_models.dart';
import '../services/route_finder.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/directions_button.dart';
import 'station_gates_screen.dart';
import 'station_info_screen.dart';

enum _StopKind { start, ride, change, end }

/// One station on the journey, in travel order.
class _Stop {
  final String name;
  final _StopKind kind;
  final RouteLeg leg; // leg the passenger is on when leaving this stop
  final RouteLeg? arrivingLeg; // leg used to reach this stop (null at start)
  final DateTime time;
  final double kmFromStart;
  final int index; // 0-based position in the journey
  const _Stop({
    required this.name,
    required this.kind,
    required this.leg,
    required this.arrivingLeg,
    required this.time,
    required this.kmFromStart,
    required this.index,
  });
}

List<_Stop> _buildStops(MetroRoute r, DateTime depart) {
  final stops = <_Stop>[];
  var t = depart;
  var km = 0.0;
  for (var li = 0; li < r.legs.length; li++) {
    final leg = r.legs[li];
    for (var si = 0; si < leg.stations.length; si++) {
      final name = leg.stations[si];
      if (si == 0) {
        if (li == 0) {
          stops.add(
            _Stop(
              name: name,
              kind: _StopKind.start,
              leg: leg,
              arrivingLeg: null,
              time: t,
              kmFromStart: 0,
              index: 0,
            ),
          );
        } else {
          // Interchange: already added as the last stop of the previous leg;
          // upgrade it and add the walking time.
          final prev = stops.removeLast();
          stops.add(
            _Stop(
              name: name,
              kind: _StopKind.change,
              leg: leg,
              arrivingLeg: prev.arrivingLeg,
              time: prev.time,
              kmFromStart: prev.kmFromStart,
              index: prev.index,
            ),
          );
          t = t.add(
            Duration(seconds: (MetroRoute.interchangeMinutes * 60).round()),
          );
        }
        continue;
      }
      final a = leg.stations[si - 1];
      t = t.add(
        Duration(seconds: (leg.line.segmentMinutes(a, name) * 60).round()),
      );
      km += segmentDistancesKm[segmentKey(a, name)]!;
      final isEnd = li == r.legs.length - 1 && si == leg.stations.length - 1;
      stops.add(
        _Stop(
          name: name,
          kind: isEnd ? _StopKind.end : _StopKind.ride,
          leg: leg,
          arrivingLeg: leg,
          time: t,
          kmFromStart: km,
          index: stops.length,
        ),
      );
    }
  }
  return stops;
}

class RouteDetailsScreen extends StatefulWidget {
  final MetroRoute route;
  const RouteDetailsScreen({super.key, required this.route});

  @override
  State<RouteDetailsScreen> createState() => _RouteDetailsScreenState();
}

class _RouteDetailsScreenState extends State<RouteDetailsScreen> {
  final Set<String> _open = {};
  late final DateTime _depart = DateTime.now().add(const Duration(minutes: 3));
  late final List<_Stop> _stops = _buildStops(widget.route, _depart);

  @override
  Widget build(BuildContext context) {
    final r = widget.route;
    final allOpen = _open.length == _stops.length;

    return Scaffold(
      appBar: SubPageAppBar(title: tr('Route Details')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          _SummaryCard(route: r, depart: _depart, arrive: _stops.last.time),
          const SizedBox(height: 12),
          DirectionsButton(
            station: r.from,
            label: tr('Directions to {station}', {
              'station': stationName(r.from),
            }),
            filled: true,
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Text(
                  tr('All {n} stations', {'n': _stops.length}),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: () => setState(
                  () => allOpen
                      ? _open.clear()
                      : _open.addAll(_stops.map((s) => s.name)),
                ),
                icon: Icon(
                  allOpen
                      ? Icons.unfold_less_rounded
                      : Icons.unfold_more_rounded,
                  size: 20,
                ),
                label: Text(
                  allOpen ? tr('Hide details') : tr('Show all details'),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              tr('Tap any station to see its information.'),
              style: const TextStyle(fontSize: 13.5, color: AppColors.muted),
            ),
          ),
          AppCard(
            padding: const EdgeInsets.fromLTRB(10, 14, 12, 6),
            child: Column(
              children: [
                for (var i = 0; i < _stops.length; i++) ...[
                  if (_stops[i].kind == _StopKind.start ||
                      _stops[i].kind == _StopKind.change)
                    _LegHeader(leg: _stops[i].leg),
                  _StopRow(
                    stop: _stops[i],
                    isLast: i == _stops.length - 1,
                    open: _open.contains(_stops[i].name),
                    onTap: () => setState(
                      () =>
                          _open.remove(_stops[i].name) ||
                          _open.add(_stops[i].name),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _fmt(DateTime d) {
  final h = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final m = d.minute.toString().padLeft(2, '0');
  return '$h:$m ${d.hour < 12 ? tr('AM') : tr('PM')}';
}

class _SummaryCard extends StatelessWidget {
  final MetroRoute route;
  final DateTime depart;
  final DateTime arrive;
  const _SummaryCard({
    required this.route,
    required this.depart,
    required this.arrive,
  });

  @override
  Widget build(BuildContext context) {
    final r = route;
    final fare = FareService.fareForRoute(r);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _End(label: tr('FROM'), name: r.from, time: depart),
              ),
              const Padding(
                padding: EdgeInsets.only(top: 18, left: 6, right: 6),
                child: Icon(Icons.arrow_forward_rounded, color: Colors.white70),
              ),
              Expanded(
                child: _End(
                  label: tr('TO'),
                  name: r.to,
                  time: arrive,
                  alignEnd: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: Colors.white24),
          const SizedBox(height: 14),
          Row(
            children: [
              _Metric(minutes(r.minutes), tr('Time')),
              _Metric(fare == null ? tr('n/a') : '₹$fare', tr('Fare')),
              _Metric('${r.stationCount}', tr('Stops')),
              _Metric('${r.interchanges}', tr('Changes')),
              _Metric(
                tr('{n} km', {'n': r.km.toStringAsFixed(1)}),
                tr('Distance'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final l in {
                for (final g in r.legs) g.line.name: g.line,
              }.values)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      LineDot(color: l.color, size: 10),
                      const SizedBox(width: 6),
                      Text(
                        tr(l.name),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _End extends StatelessWidget {
  final String label;
  final String name;
  final DateTime time;
  final bool alignEnd;
  const _End({
    required this.label,
    required this.name,
    required this.time,
    this.alignEnd = false,
  });

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: alignEnd
        ? CrossAxisAlignment.end
        : CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1,
        ),
      ),
      const SizedBox(height: 4),
      StationText(
        name,
        fontSize: 18,
        fontWeight: FontWeight.w800,
        color: Colors.white,
        altColor: Colors.white70,
        alignEnd: alignEnd,
      ),
      const SizedBox(height: 2),
      Text(
        _fmt(time),
        style: const TextStyle(color: Colors.white70, fontSize: 13),
      ),
    ],
  );
}

class _Metric extends StatelessWidget {
  final String value;
  final String label;
  const _Metric(this.value, this.label);

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            maxLines: 1,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    ),
  );
}

/// "Board Blue Line towards X" banner shown before each leg.
class _LegHeader extends StatelessWidget {
  final RouteLeg leg;
  const _LegHeader({required this.leg});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(left: 38, bottom: 6, top: 2),
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
    decoration: BoxDecoration(
      color: leg.line.color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: leg.line.color.withValues(alpha: 0.35)),
    ),
    child: Row(
      children: [
        Icon(Icons.train_rounded, size: 18, color: leg.line.color),
        const SizedBox(width: 8),
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: tr(leg.line.name),
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                TextSpan(
                  text:
                      ' ${tr('towards {station}', {'station': stationName(leg.towards)})}',
                ),
              ],
            ),
            style: const TextStyle(fontSize: 14),
          ),
        ),
        Text(
          tr('{stops} stops · {min}', {
            'stops': leg.stops,
            'min': minutes(leg.minutes.round()),
          }),
          style: const TextStyle(fontSize: 12.5, color: AppColors.muted),
        ),
      ],
    ),
  );
}

class _StopRow extends StatelessWidget {
  final _Stop stop;
  final bool isLast;
  final bool open;
  final VoidCallback onTap;
  const _StopRow({
    required this.stop,
    required this.isLast,
    required this.open,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final major = stop.kind != _StopKind.ride;
    final above = stop.arrivingLeg?.line.color;
    final below = isLast ? null : stop.leg.line.color;
    final dotColor = stop.kind == _StopKind.start
        ? AppColors.primary
        : stop.kind == _StopKind.end
        ? AppColors.danger
        : (above ?? stop.leg.line.color);
    final station = MetroData.stations[stop.name]!;

    final badge = switch (stop.kind) {
      _StopKind.start => (tr('START'), AppColors.primary),
      _StopKind.end => (tr('DESTINATION'), AppColors.danger),
      _StopKind.change => (tr('CHANGE LINE'), const Color(0xFFB26A00)),
      _StopKind.ride => null,
    };

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 52,
            child: Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Text(
                _fmt(stop.time).replaceAll(' ', '\n'),
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: 11,
                  height: 1.15,
                  color: major ? AppColors.text : AppColors.muted,
                  fontWeight: major ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          ),
          SizedBox(
            width: 30,
            child: Column(
              children: [
                Container(
                  width: 5,
                  height: 6,
                  color: above ?? Colors.transparent,
                ),
                Container(
                  width: major ? 18 : 12,
                  height: major ? 18 : 12,
                  decoration: BoxDecoration(
                    color: major ? Colors.white : dotColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: major ? dotColor : Colors.white,
                      width: major ? 4.5 : 2,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    width: 5,
                    color: below ?? Colors.transparent,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: onTap,
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (badge != null)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 2),
                                    child: Text(
                                      badge.$1,
                                      style: TextStyle(
                                        fontSize: 10,
                                        letterSpacing: 0.8,
                                        fontWeight: FontWeight.w800,
                                        color: badge.$2,
                                      ),
                                    ),
                                  ),
                                StationText(
                                  stop.name,
                                  fontSize: major ? 17 : 15,
                                  fontWeight: major
                                      ? FontWeight.w800
                                      : FontWeight.w600,
                                ),
                                if (station.isInterchange)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 3),
                                    child: Row(
                                      children: [
                                        for (final l in {
                                          for (final l in station.lines)
                                            l.name: l,
                                        }.values)
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              right: 4,
                                            ),
                                            child: LineDot(
                                              color: l.color,
                                              size: 9,
                                            ),
                                          ),
                                        const SizedBox(width: 2),
                                        Text(
                                          tr('Interchange'),
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: AppColors.muted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          Icon(
                            open
                                ? Icons.keyboard_arrow_up_rounded
                                : Icons.keyboard_arrow_down_rounded,
                            color: AppColors.muted,
                          ),
                        ],
                      ),
                    ),
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 180),
                    alignment: Alignment.topCenter,
                    child: open
                        ? _StationDetails(stop: stop, station: station)
                        : const SizedBox(width: double.infinity),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Inline information panel for one station of the journey.
class _StationDetails extends StatelessWidget {
  final _Stop stop;
  final Station station;
  const _StationDetails({required this.stop, required this.station});

  @override
  Widget build(BuildContext context) {
    final lines = {for (final l in station.lines) l.name: l}.values.toList();
    final landmark = nearbyLandmarks[station.name];
    final gates = stationGates[station.name];
    final line = stop.leg.line;

    final info = <(IconData, String)>[
      if (stop.kind == _StopKind.start)
        (
          Icons.directions_walk_rounded,
          tr('Board {line} towards {station}', {
            'line': tr(line.name),
            'station': stationName(stop.leg.towards),
          }),
        ),
      if (stop.kind == _StopKind.change) ...[
        (
          Icons.transfer_within_a_station_rounded,
          tr(
            'Get off the {from} and change to the {to} towards {station} '
            '(about {min} walk)',
            {
              'from': tr(stop.arrivingLeg!.line.name),
              'to': tr(line.name),
              'station': stationName(stop.leg.towards),
              'min': minutes(MetroRoute.interchangeMinutes.round()),
            },
          ),
        ),
      ],
      if (stop.kind == _StopKind.end)
        (Icons.flag_rounded, tr('Get off here — your destination')),
      if (stop.kind == _StopKind.ride)
        (Icons.airline_seat_recline_normal_rounded, tr('Stay on the train')),
      (
        Icons.straighten_rounded,
        stop.index == 0
            ? tr('Journey starts here')
            : tr('Stop {n} • {km} km from {station}', {
                'n': stop.index,
                'km': stop.kmFromStart.toStringAsFixed(1),
                'station': stationName(_firstName(context)),
              }),
      ),
      if (landmark != null)
        (Icons.place_rounded, tr('Nearby: {place}', {'place': tr(landmark)})),
      if (gates != null)
        (
          Icons.door_sliding_rounded,
          '${tr('{n} gates at this station', {'n': gates.length})}: '
              '${gates.where((g) => g.open).map((g) => gateExit(g) == null ? gateNumber(g) : '${gateNumber(g)} – ${gateExit(g)}').join('; ')}',
        ),
      for (final l in lines)
        (
          Icons.schedule_rounded,
          tr('{line}: first {first}, last {last} (from terminals)', {
            'line': tr(l.name),
            'first': l.firstTrain,
            'last': l.lastTrain,
          }),
        ),
    ];

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 6, bottom: 4),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [for (final l in lines) LineChip(line: l)],
          ),
          const SizedBox(height: 10),
          for (final (icon, text) in info)
            Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, size: 16, color: AppColors.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      text,
                      style: const TextStyle(fontSize: 14, height: 1.35),
                    ),
                  ),
                ],
              ),
            ),
          Row(
            children: [
              TextButton.icon(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  visualDensity: VisualDensity.compact,
                ),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => StationInfoScreen(station: station.name),
                  ),
                ),
                icon: const Icon(Icons.info_outline_rounded, size: 18),
                label: Text(tr('Full station info')),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _firstName(BuildContext context) =>
      context.findAncestorWidgetOfExactType<RouteDetailsScreen>()!.route.from;
}
