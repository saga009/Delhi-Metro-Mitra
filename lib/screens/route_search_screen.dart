import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../l10n/strings.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'route_results_screen.dart';

class RouteSearchScreen extends StatelessWidget {
  const RouteSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    return Scaffold(
      appBar: SubPageAppBar(title: tr('Find Route')),
      body: ListenableBuilder(
        listenable: state,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            FromToSelector(
              from: state.from,
              to: state.to,
              onFrom: state.setFrom,
              onTo: state.setTo,
              onSwap: state.swap,
              footer: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: FilledButton.icon(
                  onPressed: () => openRouteIfValid(
                    context,
                    state.from,
                    state.to,
                    (f, t) => RouteResultsScreen(from: f, to: t),
                  ),
                  icon: const Icon(Icons.search_rounded),
                  label: Text(tr('Find Route')),
                ),
              ),
            ),
            const SizedBox(height: 24),
            SectionTitle(tr('Recent stations'), icon: Icons.history_rounded),
            for (final s in state.recentStations.take(4))
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: AppCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  onTap: () => state.setTo(s),
                  child: Row(
                    children: [
                      const IconBadge(
                        icon: Icons.history_rounded,
                        color: AppColors.primary,
                        size: 36,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: StationText(
                          s,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
