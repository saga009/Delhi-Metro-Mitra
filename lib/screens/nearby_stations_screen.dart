import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/metro_data.dart';
import '../models/metro_models.dart';
import '../services/location_service.dart';
import '../state/app_state.dart';
import '../l10n/strings.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/directions_button.dart';
import 'route_search_screen.dart';
import 'station_info_screen.dart';

/// Shows metro stations near the user's GPS location. If location is not
/// available, the user can pick a station to search around instead.
class NearbyStationsScreen extends StatefulWidget {
  const NearbyStationsScreen({super.key});

  @override
  State<NearbyStationsScreen> createState() => _NearbyStationsScreenState();
}

class _NearbyStationsScreenState extends State<NearbyStationsScreen> {
  bool _locating = true;
  LocationResult? _gps;

  /// Station chosen manually; when set it overrides GPS.
  String? _manualStation;

  /// If the nearest station is further than this, the user is probably
  /// outside the metro network.
  static const _outsideNetworkKm = 25.0;

  @override
  void initState() {
    super.initState();
    _locate();
  }

  Future<void> _locate() async {
    setState(() {
      _locating = true;
      _manualStation = null;
    });
    final r = await LocationService.current();
    if (!mounted) return;
    setState(() {
      _gps = r;
      _locating = false;
    });
  }

  static double _km(double lat1, double lng1, double lat2, double lng2) {
    const r = 6371.0;
    final dLat = (lat2 - lat1) * math.pi / 180;
    final dLng = (lng2 - lng1) * math.pi / 180;
    final h =
        math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(lat1 * math.pi / 180) *
            math.cos(lat2 * math.pi / 180) *
            math.sin(dLng / 2) *
            math.sin(dLng / 2);
    return 2 * r * math.asin(math.sqrt(h));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SubPageAppBar(
        title: tr('Nearby Stations'),
        actions: [
          IconButton(
            tooltip: tr('Use my location'),
            icon: const Icon(Icons.my_location_rounded),
            onPressed: _locating ? null : _locate,
          ),
        ],
      ),
      body: _locating
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  Text(tr('Finding your location…')),
                ],
              ),
            )
          : _buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    final useGps = _manualStation == null && (_gps?.isOk ?? false);
    // Reference point: GPS position, a manually chosen station, or the
    // current "From" station as a last resort.
    final refStation = useGps
        ? null
        : MetroData.stations[_manualStation ??
              AppState.instance.fromOrFallback]!;
    final refLat = useGps ? _gps!.lat! : refStation!.lat;
    final refLng = useGps ? _gps!.lng! : refStation!.lng;

    final nearby =
        MetroData.stations.values
            .where((s) => s != refStation)
            .map((s) => (s, _km(refLat, refLng, s.lat, s.lng)))
            .toList()
          ..sort((a, b) => a.$2.compareTo(b.$2));
    final top = nearby.take(6).toList();
    final nearest = top.first;
    final outside = useGps && nearest.$2 > _outsideNetworkKm;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        if (useGps)
          _GpsCard(accuracyM: _gps!.accuracyM, onChange: _pickManual)
        else ...[
          if (_manualStation == null && _gps?.issue != null)
            _IssueBanner(issue: _gps!.issue!, onRetry: _locate),
          const SizedBox(height: 8),
          StationField(
            label: tr('Showing stations near'),
            value: refStation!.name,
            iconColor: AppColors.primary,
            onTap: _pickManual,
          ),
        ],
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            height: 190,
            child: CustomPaint(
              size: Size.infinite,
              painter: _MiniMapPainter(
                refLat,
                refLng,
                top.map((e) => e.$1).toList(),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (outside)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: AppCard(
              color: const Color(0xFFFFF4E0),
              child: Row(
                children: [
                  const Icon(
                    Icons.travel_explore_rounded,
                    color: Color(0xFFF08A24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      tr(
                        'You seem to be outside the Delhi Metro network. '
                        'Showing the closest stations anyway.',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tr('Nearest Station'),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(
                    child: StationText(
                      nearest.$1.name,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (!outside) ...[
                    const Icon(
                      Icons.directions_walk_rounded,
                      color: AppColors.primary,
                    ),
                    Text(
                      ' ${minutes(_walkMin(nearest.$2))}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ],
              ),
              Text(
                '≈ ${_dist(nearest.$2)}',
                style: const TextStyle(color: AppColors.muted),
              ),
              const SizedBox(height: 14),
              DirectionsButton(station: nearest.$1.name),
              const SizedBox(height: 10),
              FilledButton.icon(
                onPressed: () {
                  AppState.instance.setFrom(nearest.$1.name);
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const RouteSearchScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.alt_route_rounded),
                label: Text(tr('Plan Your Trip')),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SectionTitle(tr('Other stations nearby')),
        for (final (s, km) in top.skip(1))
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: AppCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => StationInfoScreen(station: s.name),
                ),
              ),
              child: Row(
                children: [
                  for (final c in {for (final l in s.lines) l.color})
                    Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: LineDot(color: c, size: 10),
                    ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: StationText(
                      s.name,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    _dist(km),
                    style: const TextStyle(color: AppColors.muted),
                  ),
                ],
              ),
            ),
          ),
        Text(
          tr('Distances are straight-line; walking routes may be longer.'),
          style: const TextStyle(fontSize: 11.5, color: AppColors.muted),
        ),
      ],
    );
  }

  Future<void> _pickManual() async {
    final s = await pickStation(context, title: tr('Search near station'));
    if (s != null) setState(() => _manualStation = s);
  }

  static String _dist(double km) =>
      km < 1 ? '${(km * 1000).round()} m' : '${km.toStringAsFixed(1)} km';
  static int _walkMin(double km) => math.max(1, (km * 1.3 / 5 * 60).round());
}

class _GpsCard extends StatelessWidget {
  final double? accuracyM;
  final VoidCallback onChange;
  const _GpsCard({required this.accuracyM, required this.onChange});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          const Icon(Icons.my_location_rounded, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr('Using your current location'),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                if (accuracyM != null)
                  Text(
                    tr('Accuracy ±{n} m', {'n': accuracyM!.round()}),
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.muted,
                    ),
                  ),
              ],
            ),
          ),
          TextButton(onPressed: onChange, child: Text(tr('Change'))),
        ],
      ),
    );
  }
}

class _IssueBanner extends StatelessWidget {
  final LocationIssue issue;
  final VoidCallback onRetry;
  const _IssueBanner({required this.issue, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final (message, actionLabel, action) = switch (issue) {
      LocationIssue.serviceDisabled => (
        'Location is turned off. Turn it on to find stations near you.',
        'Turn on',
        LocationService.openLocationSettings,
      ),
      LocationIssue.denied => (
        'Location permission was denied.',
        'Allow',
        null,
      ),
      LocationIssue.deniedForever => (
        'Location permission is blocked. Enable it in app settings.',
        'Settings',
        LocationService.openAppSettings,
      ),
      LocationIssue.unavailable => (
        'Could not get your location right now.',
        'Retry',
        null,
      ),
    };
    return AppCard(
      color: const Color(0xFFFFF4E0),
      padding: const EdgeInsets.fromLTRB(14, 10, 6, 10),
      child: Row(
        children: [
          const Icon(Icons.location_off_rounded, color: Color(0xFFF08A24)),
          const SizedBox(width: 12),
          Expanded(child: Text(tr(message))),
          TextButton(
            onPressed: () async {
              if (action != null) {
                await action();
              } else {
                onRetry();
              }
            },
            child: Text(tr(actionLabel)),
          ),
          if (action != null)
            IconButton(
              tooltip: tr('Retry'),
              icon: const Icon(Icons.refresh_rounded),
              onPressed: onRetry,
            ),
        ],
      ),
    );
  }
}

class _MiniMapPainter extends CustomPainter {
  final double lat;
  final double lng;
  final List<Station> others;
  _MiniMapPainter(this.lat, this.lng, this.others);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFEFF3F8),
    );
    final road = Paint()
      ..color = Colors.white
      ..strokeWidth = 6;
    final minor = Paint()
      ..color = const Color(0xFFF9E3A8)
      ..strokeWidth = 3;
    final rnd = math.Random((lat * 1000).round() ^ (lng * 1000).round());
    for (var i = 0; i < 7; i++) {
      final y = rnd.nextDouble() * size.height;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y + rnd.nextDouble() * 60 - 30),
        i.isEven ? road : minor,
      );
      final x = rnd.nextDouble() * size.width;
      canvas.drawLine(
        Offset(x, 0),
        Offset(x + rnd.nextDouble() * 60 - 30, size.height),
        i.isEven ? minor : road,
      );
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.08, size.height * 0.15, 60, 40),
        const Radius.circular(8),
      ),
      Paint()..color = const Color(0xFFD7EFD9),
    );

    final c = Offset(size.width / 2, size.height / 2);
    final kx = math.cos(lat * math.pi / 180);
    var maxD = 0.0;
    for (final s in others) {
      maxD = math.max(
        maxD,
        math.max((s.lat - lat).abs(), ((s.lng - lng) * kx).abs()),
      );
    }
    final scale =
        (math.min(size.width, size.height) / 2 - 18) / (maxD == 0 ? 1 : maxD);
    for (final s in others) {
      final o = c + Offset((s.lng - lng) * kx * scale, (lat - s.lat) * scale);
      canvas.drawCircle(o, 11, Paint()..color = Colors.white);
      canvas.drawCircle(
        o,
        11,
        Paint()
          ..color = AppColors.danger
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5,
      );
      final tp = TextPainter(
        text: const TextSpan(
          text: 'M',
          style: TextStyle(
            color: AppColors.danger,
            fontSize: 11,
            fontWeight: FontWeight.w900,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, o - Offset(tp.width / 2, tp.height / 2));
    }
    canvas.drawCircle(
      c,
      22,
      Paint()..color = AppColors.primary.withValues(alpha: 0.18),
    );
    canvas.drawCircle(c, 9, Paint()..color = Colors.white);
    canvas.drawCircle(c, 6.5, Paint()..color = AppColors.primary);
  }

  @override
  bool shouldRepaint(covariant _MiniMapPainter old) =>
      old.lat != lat || old.lng != lng;
}
