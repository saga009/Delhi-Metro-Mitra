import 'package:flutter/material.dart';

import '../data/metro_data.dart';
import '../models/metro_models.dart';
import '../state/app_state.dart';
import '../l10n/strings.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

/// First / last train timings at a station, per direction.
/// Timings are derived from terminal departure times plus average running
/// time, so they are approximate.
class TrainTimingsScreen extends StatefulWidget {
  const TrainTimingsScreen({super.key});

  @override
  State<TrainTimingsScreen> createState() => _TrainTimingsScreenState();
}

class _TrainTimingsScreenState extends State<TrainTimingsScreen> {
  late String _station = AppState.instance.fromOrFallback;
  late MetroLine _line = MetroData.stations[_station]!.lines.first;
  bool _towardsEnd = true;
  bool _weekend = false;

  void _setStation(String s) {
    setState(() {
      _station = s;
      _line = MetroData.stations[s]!.lines.first;
      _towardsEnd = _line.stations.last != s;
    });
  }

  @override
  Widget build(BuildContext context) {
    final st = MetroData.stations[_station]!;
    final idx = _line.stations.indexOf(_station);
    final canEnd = idx < _line.stations.length - 1;
    final canStart = idx > 0;
    if (_towardsEnd && !canEnd) _towardsEnd = false;
    if (!_towardsEnd && !canStart) _towardsEnd = true;

    final originIdx = _towardsEnd ? 0 : _line.stations.length - 1;
    final offset = _line.minutesBetween(originIdx, idx).round();
    final first = _add(
      _weekend ? _shift(_line.firstTrain, 15) : _line.firstTrain,
      offset,
    );
    final last = _add(_line.lastTrain, offset);

    return Scaffold(
      appBar: SubPageAppBar(title: tr('Train Timings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          StationField(
            label: tr('Station'),
            value: _station,
            iconColor: AppColors.primary,
            onTap: () async {
              final s = await pickStation(context);
              if (s != null) _setStation(s);
            },
          ),
          if (st.lines.length > 1) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                for (final l in st.lines)
                  ChoiceChip(
                    avatar: LineDot(color: l.color),
                    label: Text(tr(l.name)),
                    selected: l == _line,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _line = l),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 14),
          Row(
            children: [
              if (canEnd)
                Expanded(
                  child: _pill(
                    tr('Towards {station}', {
                      'station': stationName(_line.endTerminal),
                    }),
                    _towardsEnd,
                    () => setState(() => _towardsEnd = true),
                  ),
                ),
              if (canEnd && canStart) const SizedBox(width: 10),
              if (canStart)
                Expanded(
                  child: _pill(
                    tr('Towards {station}', {
                      'station': stationName(_line.startTerminal),
                    }),
                    !_towardsEnd,
                    () => setState(() => _towardsEnd = false),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _pill(
                  tr('Weekday'),
                  !_weekend,
                  () => setState(() => _weekend = false),
                  big: true,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _pill(
                  tr('Sunday'),
                  _weekend,
                  () => setState(() => _weekend = true),
                  big: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _TimeCard(label: tr('First Train'), time: first),
          const SizedBox(height: 12),
          _TimeCard(label: tr('Last Train'), time: last),
          const SizedBox(height: 16),
          Text(
            tr(
              'Approximate timings based on terminal departures and running time over track distance. '
              'Frequency: every 2–5 min at peak hours, 5–10 min otherwise.',
            ),
            style: const TextStyle(fontSize: 12, color: AppColors.muted),
          ),
        ],
      ),
    );
  }

  Widget _pill(
    String text,
    bool selected,
    VoidCallback onTap, {
    bool big = false,
  }) {
    return Material(
      color: selected ? AppColors.primary : Colors.white,
      borderRadius: BorderRadius.circular(12),
      elevation: selected ? 2 : 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: big ? 12 : 10, horizontal: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: TextStyle(
              fontSize: big ? 15 : 12.5,
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : AppColors.text,
            ),
          ),
        ),
      ),
    );
  }

  static String _shift(String hhmm, int minutes) => _add(hhmm, minutes);

  static String _add(String hhmm, int minutes) {
    final parts = hhmm.split(':');
    var total = int.parse(parts[0]) * 60 + int.parse(parts[1]) + minutes;
    total %= 24 * 60;
    return '${(total ~/ 60).toString().padLeft(2, '0')}:${(total % 60).toString().padLeft(2, '0')}';
  }
}

class _TimeCard extends StatelessWidget {
  final String label;
  final String time;
  const _TimeCard({required this.label, required this.time});

  @override
  Widget build(BuildContext context) {
    final parts = time.split(':');
    final h = int.parse(parts[0]);
    final display =
        '${(h % 12 == 0 ? 12 : h % 12).toString().padLeft(2, '0')}:${parts[1]} ${h < 12 ? tr('AM') : tr('PM')}';
    return AppCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: AppColors.primaryLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.directions_subway_rounded,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 13, color: AppColors.muted),
                ),
                const SizedBox(height: 2),
                Text(
                  display,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
