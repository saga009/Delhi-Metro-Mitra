import 'package:flutter/material.dart';

import '../data/metro_data.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class StationGatesScreen extends StatelessWidget {
  final String station;
  const StationGatesScreen({super.key, required this.station});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SubPageAppBar(title: tr('Station Gates')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          StationText(station, fontSize: 22, fontWeight: FontWeight.w800),
          const SizedBox(height: 16),
          GatesList(station: station),
        ],
      ),
    );
  }
}

/// Gate number for display; "Subway" / "All" are translated.
String gateNumber(GateInfo g) => switch (g.number) {
  'Subway' || 'All' => tr(g.number),
  _ => g.number,
};

String gateLabel(GateInfo g) => tr('Gate {n}', {'n': gateNumber(g)});

/// Gate qualifier ("Pink Line", "Exit only") in the app language.
String? gateNote(GateInfo g) =>
    AppState.instance.isHindi ? (g.noteHi ?? g.note) : g.note;

String gateSideLabel(GateSide side) => tr(switch (side) {
  GateSide.n => 'North side',
  GateSide.ne => 'North-east side',
  GateSide.e => 'East side',
  GateSide.se => 'South-east side',
  GateSide.s => 'South side',
  GateSide.sw => 'South-west side',
  GateSide.w => 'West side',
  GateSide.nw => 'North-west side',
});

/// Where the gate leads, in the app language where DMRC gives Hindi text.
String? gateExit(GateInfo g) =>
    AppState.instance.isHindi ? (g.exitToHi ?? g.exitTo) : g.exitTo;

/// All gates of a station: number, side, exit road and step-free access.
class GatesList extends StatelessWidget {
  final String station;
  const GatesList({super.key, required this.station});

  @override
  Widget build(BuildContext context) {
    final gates = stationGates[station];
    if (gates == null || gates.isEmpty) {
      return AppCard(
        child: Row(
          children: [
            const Icon(Icons.info_outline_rounded, color: AppColors.muted),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                tr(
                  'Gate details for this station are not available yet. '
                  'Follow the exit signage inside the station.',
                ),
                style: const TextStyle(height: 1.4),
              ),
            ),
          ],
        ),
      );
    }
    final stepFree = gates.where((g) => g.stepFree && g.open).length;
    final closed = gates.where((g) => !g.open).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppCard(
          color: AppColors.primaryLight,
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
                      tr('{n} gates at this station', {'n': gates.length}),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      gates.map(gateNumber).toSet().join(' · '),
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                    if (closed > 0) ...[
                      const SizedBox(height: 3),
                      Text(
                        tr('{n} currently closed', {'n': closed}),
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AppColors.danger,
                        ),
                      ),
                    ],
                    if (stepFree > 0) ...[
                      const SizedBox(height: 3),
                      Text(
                        tr('{n} with step-free access', {'n': stepFree}),
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        for (final g in gates)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _GateCard(gate: g),
          ),
        const SizedBox(height: 4),
        Text(
          tr(
            'Gate details from DMRC; station side from OpenStreetMap. '
            'Gates can close for works — always follow the signage at the station.',
          ),
          style: const TextStyle(fontSize: 11.5, color: AppColors.muted),
        ),
      ],
    );
  }
}

class _GateCard extends StatelessWidget {
  final GateInfo gate;
  const _GateCard({required this.gate});

  @override
  Widget build(BuildContext context) {
    final exit = gateExit(gate);
    final note = gateNote(gate);
    final color = gate.open ? AppColors.primary : AppColors.muted;
    return Opacity(
      opacity: gate.open ? 1 : 0.7,
      child: AppCard(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 62,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    tr('GATE'),
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      letterSpacing: 0.8,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      gateNumber(gate),
                      maxLines: 1,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        height: 1.1,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (note != null || !gate.open)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          if (note != null) _Chip(note, AppColors.primary),
                          if (!gate.open) _Chip(tr('Closed'), AppColors.danger),
                        ],
                      ),
                    ),
                  Text(
                    exit ?? gateLabel(gate),
                    style: const TextStyle(
                      fontSize: 15.5,
                      height: 1.3,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (gate.side != null) ...[
                    const SizedBox(height: 4),
                    _Detail(
                      icon: Icons.explore_rounded,
                      text: gateSideLabel(gate.side!),
                    ),
                  ],
                  if (gate.stepFree) ...[
                    const SizedBox(height: 4),
                    _Detail(
                      icon: Icons.accessible_rounded,
                      text: tr('Step-free / wheelchair access'),
                      color: AppColors.success,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  final Color color;
  const _Chip(this.text, this.color);

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(6),
    ),
    child: Text(
      text,
      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: color),
    ),
  );
}

class _Detail extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color? color;
  const _Detail({required this.icon, required this.text, this.color});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, size: 16, color: color ?? AppColors.muted),
      const SizedBox(width: 6),
      Flexible(
        child: Text(
          text,
          style: TextStyle(fontSize: 13, color: color ?? AppColors.muted),
        ),
      ),
    ],
  );
}
