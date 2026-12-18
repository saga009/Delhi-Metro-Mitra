import 'package:flutter/material.dart';

import '../services/route_finder.dart';
import '../state/app_state.dart';
import '../l10n/strings.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class FareCalculatorScreen extends StatefulWidget {
  const FareCalculatorScreen({super.key});

  @override
  State<FareCalculatorScreen> createState() => _FareCalculatorScreenState();
}

class _FareCalculatorScreenState extends State<FareCalculatorScreen> {
  bool _holiday =
      AppState.instance.holidayFaresByDefault ||
      DateTime.now().weekday == DateTime.sunday;

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    return Scaffold(
      appBar: SubPageAppBar(title: tr('Fare Calculator')),
      body: ListenableBuilder(
        listenable: state,
        builder: (context, _) {
          final from = state.from, to = state.to;
          final valid = from != null && to != null && from != to;
          final route = valid ? RouteFinder.bestRoute(from, to) : null;
          final fare = valid
              ? FareService.fareBetween(from, to, holiday: _holiday)
              : null;
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            children: [
              FromToSelector(
                from: state.from,
                to: state.to,
                onFrom: state.setFrom,
                onTo: state.setTo,
                onSwap: state.swap,
              ),
              const SizedBox(height: 14),
              SegmentedButton<bool>(
                segments: [
                  ButtonSegment(value: false, label: Text(tr('Weekday'))),
                  ButtonSegment(
                    value: true,
                    label: Text(tr('Sunday / Holiday')),
                  ),
                ],
                selected: {_holiday},
                showSelectedIcon: false,
                onSelectionChanged: (v) => setState(() => _holiday = v.first),
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 24,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  gradient: route == null ? null : AppColors.heroGradient,
                  color: route == null ? Colors.white : null,
                  borderRadius: BorderRadius.circular(18),
                  border: route == null
                      ? Border.all(color: AppColors.border)
                      : null,
                ),
                child: route == null
                    ? Column(
                        children: [
                          const IconBadge(
                            icon: Icons.currency_rupee_rounded,
                            color: AppColors.primary,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            tr('Choose two different stations to see the fare'),
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: AppColors.muted),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          Text(
                            _holiday
                                ? tr('SUNDAY / HOLIDAY FARE')
                                : tr('WEEKDAY FARE'),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                              letterSpacing: 1,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            fare != null ? '₹$fare' : tr('Fare n/a'),
                            style: const TextStyle(
                              fontSize: 46,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          if (fare == null)
                            Text(
                              tr(
                                'Airport Express fare not available. Please check with DMRC.',
                              ),
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.white70),
                            ),
                          const SizedBox(height: 14),
                          Container(height: 1, color: Colors.white24),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              _FareStat(
                                tr('{n} km', {
                                  'n': FareService.shortestKm(
                                    from!,
                                    to!,
                                  ).toStringAsFixed(1),
                                }),
                                tr('Distance'),
                              ),
                              _FareStat(minutes(route.minutes), tr('Time')),
                              _FareStat('${route.stationCount}', tr('Stops')),
                              _FareStat('${route.interchanges}', tr('Changes')),
                            ],
                          ),
                        ],
                      ),
              ),
              const SizedBox(height: 18),
              SectionTitle(tr('Fare slabs (token / QR)')),
              AppCard(
                child: Column(
                  children: [
                    for (final (range, wd, hd) in const [
                      ('0 – 2 km', 11, 11),
                      ('2 – 5 km', 21, 11),
                      ('5 – 12 km', 32, 21),
                      ('12 – 21 km', 43, 32),
                      ('21 – 32 km', 54, 43),
                      ('Above 32 km', 64, 54),
                    ])
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          children: [
                            Expanded(child: Text(tr(range))),
                            SizedBox(
                              width: 60,
                              child: Text(
                                '₹$wd',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 60,
                              child: Text(
                                '₹$hd',
                                style: const TextStyle(color: AppColors.muted),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 6),
                    Text(
                      tr(
                        'Weekday / Sunday & holiday fares. Smart card users get a 10% '
                        'discount. Fare is based on the shortest track distance '
                        'between the two stations. Airport Express trips use that line\'s '
                        'own fare table (weekday fares; Sunday fares not known).',
                      ),
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FareStat extends StatelessWidget {
  final String value;
  final String label;
  const _FareStat(this.value, this.label);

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
