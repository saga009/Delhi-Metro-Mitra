import 'package:flutter/material.dart';

import '../l10n/strings.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

/// Service alerts. Content is static for now; connect to a backend or RSS
/// feed to show live DMRC notices.
class AlertsScreen extends StatelessWidget {
  final bool embedded;
  const AlertsScreen({super.key, this.embedded = false});

  @override
  Widget build(BuildContext context) {
    const alerts = [
      (
        Icons.info_rounded,
        AppColors.primary,
        'Travel tip',
        'Use a smart card or QR ticket to skip token queues and save on fares.',
      ),
      (
        Icons.schedule_rounded,
        Color(0xFFF08A24),
        'Timings',
        'Services start around 5:00–6:00 AM and the last trains leave terminals around 11:00–11:30 PM. Timings may change on special days.',
      ),
      (
        Icons.support_agent_rounded,
        AppColors.success,
        'Helpline',
        'DMRC helpline: 155370. For emergencies on board, use the passenger emergency button near the doors.',
      ),
    ];
    return Scaffold(
      appBar: SubPageAppBar(
        title: tr('Alerts'),
        showBack: !embedded,
        showHome: false,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: alerts.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (_, i) {
          final (icon, color, title, body) = alerts[i];
          return AppCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconBadge(icon: icon, color: color),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr(title),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(tr(body), style: const TextStyle(height: 1.35)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
