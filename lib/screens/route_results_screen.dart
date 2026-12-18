import 'package:flutter/material.dart';

import '../l10n/strings.dart';
import '../models/metro_models.dart';
import '../services/route_finder.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'route_details_screen.dart';

class RouteResultsScreen extends StatelessWidget {
  final String from;
  final String to;
  const RouteResultsScreen({super.key, required this.from, required this.to});

  @override
  Widget build(BuildContext context) {
    final options = RouteFinder.findRoutes(from, to);
    return Scaffold(
      appBar: SubPageAppBar(title: tr('Route Results')),
      body: options.isEmpty
          ? Center(
              child: Text(
                tr('No route found'),
                style: const TextStyle(fontSize: 17),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                _JourneyHeader(from: from, to: to),
                const SizedBox(height: 16),
                for (final o in options) ...[
                  _RouteCard(option: o),
                  const SizedBox(height: 16),
                ],
                Text(
                  tr(
                    'Fares use the shortest track distance between the stations; '
                    'journey times are estimates. Please confirm with DMRC.',
                  ),
                  style: const TextStyle(fontSize: 13, color: AppColors.muted),
                ),
              ],
            ),
    );
  }
}

/// Large From → To block at the top of the results.
class _JourneyHeader extends StatelessWidget {
  final String from;
  final String to;
  const _JourneyHeader({required this.from, required this.to});

  @override
  Widget build(BuildContext context) {
    Widget end(String label, String station, Color color) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: StationMarker(color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  letterSpacing: 1,
                  fontWeight: FontWeight.w700,
                  color: AppColors.muted,
                ),
              ),
              const SizedBox(height: 2),
              StationText(station, fontSize: 20, fontWeight: FontWeight.w800),
            ],
          ),
        ),
      ],
    );

    return AppCard(
      child: Column(
        children: [
          end(tr('FROM'), from, AppColors.primary),
          Padding(
            padding: const EdgeInsets.only(left: 14),
            child: Row(
              children: [
                Container(width: 2, height: 22, color: AppColors.border),
              ],
            ),
          ),
          end(tr('TO'), to, AppColors.danger),
        ],
      ),
    );
  }
}

class _RouteCard extends StatelessWidget {
  final RouteOption option;
  const _RouteCard({required this.option});

  @override
  Widget build(BuildContext context) {
    final r = option.route;
    final fastest = option.tags.contains(RouteCriteria.fastest);
    final minChange = option.tags.contains(RouteCriteria.minInterchange);
    final fare = FareService.fareForRoute(r);
    return AppCard(
      padding: const EdgeInsets.all(18),
      onTap: () => Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => RouteDetailsScreen(route: r))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _Tag(
                text: fastest ? tr('Fastest Route') : tr('Recommended'),
                color: Colors.white,
                background: AppColors.primary,
              ),
              if (minChange)
                _Tag(
                  text: tr('Minimum Interchange'),
                  color: const Color(0xFF1E6B36),
                  background: AppColors.successLight,
                ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _Stat(
                  icon: Icons.schedule_rounded,
                  value: minutes(r.minutes),
                  label: tr('Time'),
                ),
              ),
              Expanded(
                child: _Stat(
                  icon: Icons.currency_rupee_rounded,
                  value: fare == null ? '—' : '₹$fare',
                  label: tr('Fare'),
                ),
              ),
              Expanded(
                child: _Stat(
                  icon: Icons.transfer_within_a_station_rounded,
                  value: '${r.interchanges}',
                  label: tr('Changes'),
                ),
              ),
              Expanded(
                child: _Stat(
                  icon: Icons.linear_scale_rounded,
                  value: '${r.stationCount}',
                  label: tr('Stops'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(height: 1, color: AppColors.border),
          const SizedBox(height: 16),
          _Steps(route: r),
          const SizedBox(height: 6),
          Container(height: 1, color: AppColors.border),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.format_list_bulleted_rounded,
                size: 22,
                color: AppColors.primary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  tr('View all {n} stations & details', {
                    'n': r.stationCount + 1,
                  }),
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.primary),
            ],
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String text;
  final Color color;
  final Color background;
  const _Tag({
    required this.text,
    required this.color,
    required this.background,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 14),
    ),
  );
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _Stat({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Icon(icon, size: 22, color: AppColors.primary),
      const SizedBox(height: 4),
      FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          value,
          maxLines: 1,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
      ),
      Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 13, color: AppColors.muted),
      ),
    ],
  );
}

/// The route as plain steps: board a line, change at a station, get off.
class _Steps extends StatelessWidget {
  final MetroRoute route;
  const _Steps({required this.route});

  @override
  Widget build(BuildContext context) {
    final legs = route.legs;
    return Column(
      children: [
        for (var i = 0; i < legs.length; i++) ...[
          _StepRow(
            color: legs[i].line.color,
            icon: i == 0
                ? Icons.login_rounded
                : Icons.transfer_within_a_station_rounded,
            title: i == 0 ? tr('Board at') : tr('Change at'),
            station: legs[i].from,
            lineText: tr('{line} towards {station}', {
              'line': tr(legs[i].line.name),
              'station': stationName(legs[i].towards),
            }),
            meta: tr('{stops} stops · {min}', {
              'stops': legs[i].stops,
              'min': minutes(legs[i].minutes.round()),
            }),
            showRail: true,
          ),
        ],
        _StepRow(
          color: AppColors.danger,
          icon: Icons.flag_rounded,
          title: tr('Get off at'),
          station: route.to,
          showRail: false,
        ),
      ],
    );
  }
}

class _StepRow extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String title;
  final String station;
  final String? lineText;
  final String? meta;
  final bool showRail;
  const _StepRow({
    required this.color,
    required this.icon,
    required this.title,
    required this.station,
    this.lineText,
    this.meta,
    required this.showRail,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 36,
            child: Column(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 20, color: color),
                ),
                if (showRail)
                  Expanded(
                    child: Container(
                      width: 6,
                      margin: const EdgeInsets.symmetric(vertical: 3),
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: showRail ? 18 : 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  StationText(
                    station,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                  if (lineText != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      lineText!,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.3,
                        fontWeight: FontWeight.w700,
                        color: Color.lerp(color, Colors.black, 0.35),
                      ),
                    ),
                  ],
                  if (meta != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      meta!,
                      style: const TextStyle(
                        fontSize: 14.5,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
