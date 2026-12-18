import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../l10n/strings.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'facilities_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) => Scaffold(
        appBar: SubPageAppBar(title: tr('Settings')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const IconBadge(
                        icon: Icons.translate_rounded,
                        color: AppColors.primary,
                        size: 38,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          tr('App language'),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<AppLanguage>(
                      segments: [
                        for (final l in AppLanguage.values)
                          ButtonSegment(value: l, label: Text(l.label)),
                      ],
                      selected: {state.language},
                      showSelectedIcon: false,
                      onSelectionChanged: (v) => state.setLanguage(v.first),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tr('Station names are always shown in Hindi and English.'),
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  SwitchListTile(
                    secondary: const IconBadge(
                      icon: Icons.notifications_active_rounded,
                      color: AppColors.primary,
                      size: 38,
                    ),
                    title: Text(tr('Service alerts')),
                    value: state.serviceAlerts,
                    onChanged: state.setServiceAlerts,
                  ),
                  const Divider(),
                  SwitchListTile(
                    secondary: const IconBadge(
                      icon: Icons.event_rounded,
                      color: Color(0xFFF08A24),
                      size: 38,
                    ),
                    title: Text(tr('Show holiday fares by default')),
                    subtitle: Text(tr('Fare Calculator opens on Sunday fares')),
                    value: state.holidayFaresByDefault,
                    onChanged: state.setHolidayFaresByDefault,
                  ),
                  const Divider(),
                  ListTile(
                    leading: const IconBadge(
                      icon: Icons.accessible_rounded,
                      color: AppColors.success,
                      size: 38,
                    ),
                    title: Text(tr('Station facilities')),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const FacilitiesScreen(),
                      ),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const IconBadge(
                      icon: Icons.info_rounded,
                      color: Color(0xFF0F9BB5),
                      size: 38,
                    ),
                    title: Text(tr('About')),
                    subtitle: Text(
                      '${tr('Delhi Metro Mitra')} v1.0.0\n'
                      '${tr('Unofficial app. Not affiliated with DMRC. Data is indicative.')}\n'
                      '${tr('Gate details from DMRC. Station locations and Hindi names © OpenStreetMap contributors (ODbL).')}',
                    ),
                    isThreeLine: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
