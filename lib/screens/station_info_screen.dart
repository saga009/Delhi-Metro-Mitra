import 'package:flutter/material.dart';

import '../data/metro_data.dart';
import '../l10n/strings.dart';
import '../models/metro_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/directions_button.dart';
import 'facilities_screen.dart';
import 'station_gates_screen.dart';

class StationInfoScreen extends StatefulWidget {
  final String? station;
  const StationInfoScreen({super.key, this.station});

  @override
  State<StationInfoScreen> createState() => _StationInfoScreenState();
}

class _StationInfoScreenState extends State<StationInfoScreen> {
  late String _station = widget.station ?? AppState.instance.fromOrFallback;
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final st = MetroData.stations[_station]!;
    final gateCount = stationGates[_station]?.length;
    final tabs = [
      tr('Info'),
      gateCount == null ? tr('Gates') : '${tr('Gates')} ($gateCount)',
      tr('Escalator'),
      tr('Facilities'),
    ];
    return Scaffold(
      appBar: SubPageAppBar(
        title: stationName(_station),
        actions: [
          IconButton(
            tooltip: tr('Change station'),
            icon: const Icon(Icons.search_rounded),
            onPressed: () async {
              final s = await pickStation(context);
              if (s != null) setState(() => _station = s);
            },
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: AppCard(
              child: Row(
                children: [
                  IconBadge(
                    icon: Icons.directions_subway_filled_rounded,
                    color: st.lines.first.color,
                    size: 52,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        StationText(
                          _station,
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final l in {
                              for (final l in st.lines) l.name: l,
                            }.values)
                              LineChip(line: l),
                            if (st.isInterchange)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryLight,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  tr('Interchange'),
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (var i = 0; i < tabs.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(tabs[i]),
                            selected: _tab == i,
                            showCheckmark: false,
                            onSelected: (_) => setState(() => _tab = i),
                            selectedColor: AppColors.primary,
                            backgroundColor: Colors.white,
                            side: const BorderSide(color: AppColors.border),
                            labelStyle: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: _tab == i ? Colors.white : AppColors.text,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                switch (_tab) {
                  0 => _InfoTab(
                    station: st,
                    onShowGates: () => setState(() => _tab = 1),
                  ),
                  1 => GatesList(station: _station),
                  2 => const FacilitiesGrid(
                    only: {'Escalator', 'Lift', 'Accessibility'},
                  ),
                  _ => const FacilitiesGrid(),
                },
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoTab extends StatelessWidget {
  final Station station;
  final VoidCallback onShowGates;
  const _InfoTab({required this.station, required this.onShowGates});

  @override
  Widget build(BuildContext context) {
    final landmark = nearbyLandmarks[station.name];
    final seen = <String>{};
    final lines = station.lines.where((l) => seen.add(l.name)).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (landmark != null)
          AppCard(
            child: Row(
              children: [
                const IconBadge(
                  icon: Icons.location_on_rounded,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr('Nearby Landmark'),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(tr(landmark), style: const TextStyle(fontSize: 14)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        if (landmark != null) const SizedBox(height: 14),
        _GatesSummary(station: station.name, onTap: onShowGates),
        const SizedBox(height: 14),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const IconBadge(
                    icon: Icons.schedule_rounded,
                    color: AppColors.primary,
                    size: 36,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    station.isInterchange
                        ? tr('Lines & timings')
                        : tr('Line timings'),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              for (final l in lines)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Row(
                    children: [
                      LineDot(color: l.color, size: 12),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          tr(l.name),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text(
                        '${l.firstTrain} – ${l.lastTrain}',
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 10),
              Text(
                tr('Approximate first/last departures from line terminals.'),
                style: const TextStyle(fontSize: 11.5, color: AppColors.muted),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        DirectionsButton(station: station.name, filled: true),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => AppState.instance.setFrom(station.name),
                child: Text(tr('Set as From')),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton(
                onPressed: () => AppState.instance.setTo(station.name),
                child: Text(tr('Set as To')),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Gate count and numbers on the Info tab; tapping opens the Gates tab.
class _GatesSummary extends StatelessWidget {
  final String station;
  final VoidCallback onTap;
  const _GatesSummary({required this.station, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final gates = stationGates[station];
    return AppCard(
      onTap: gates == null ? null : onTap,
      child: Row(
        children: [
          const IconBadge(
            icon: Icons.door_sliding_rounded,
            color: AppColors.primary,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  gates == null
                      ? tr('Gates')
                      : tr('{n} gates at this station', {'n': gates.length}),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  gates == null
                      ? tr('Gate details not available yet')
                      : tr('Gate {n}', {
                          'n': gates.map(gateNumber).toSet().join(', '),
                        }),
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
          if (gates != null) const Icon(Icons.chevron_right_rounded),
        ],
      ),
    );
  }
}
