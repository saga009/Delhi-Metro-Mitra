import 'package:flutter/material.dart';

import '../l10n/strings.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class FacilitiesScreen extends StatelessWidget {
  const FacilitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SubPageAppBar(title: tr('Facilities')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: FacilitiesGrid(),
      ),
    );
  }
}

class _Facility {
  final String name;
  final IconData icon;
  final Color bg;
  final String detail;
  const _Facility(this.name, this.icon, this.bg, this.detail);
}

const _facilities = [
  _Facility(
    'Escalator',
    Icons.escalator_rounded,
    Color(0xFFE6EEFD),
    'Escalators connect concourse and platform levels. Stand on the left, walk on the right.',
  ),
  _Facility(
    'Lift',
    Icons.elevator_rounded,
    Color(0xFFE6EEFD),
    'Lifts are available at entry gates and platforms. Priority for senior citizens, persons with disabilities and parents with prams.',
  ),
  _Facility(
    'Washroom',
    Icons.wc_rounded,
    Color(0xFFEDE7F6),
    'Toilets are available at most stations, usually in the unpaid concourse area.',
  ),
  _Facility(
    'Parking',
    Icons.local_parking_rounded,
    Color(0xFFE6EEFD),
    'Parking is available at many stations. See Parking Rates in the menu for indicative charges.',
  ),
  _Facility(
    'Customer Care',
    Icons.headset_mic_rounded,
    Color(0xFFE6EEFD),
    'Customer care centres handle card issues, lost & found and complaints. DMRC helpline: 155370.',
  ),
  _Facility(
    'Accessibility',
    Icons.accessible_rounded,
    Color(0xFFE6EEFD),
    'Ramps, tactile paths, wheelchairs on request and reserved seats are available across the network.',
  ),
];

class FacilitiesGrid extends StatelessWidget {
  final Set<String>? only;
  const FacilitiesGrid({super.key, this.only});

  @override
  Widget build(BuildContext context) {
    final list = _facilities
        .where((f) => only == null || only!.contains(f.name))
        .toList();
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 14,
      crossAxisSpacing: 14,
      childAspectRatio: 1.1,
      children: [
        for (final f in list)
          AppCard(
            color: f.bg,
            onTap: () => showModalBottomSheet(
              context: context,
              showDragHandle: true,
              builder: (_) => Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(f.icon, color: AppColors.primary, size: 30),
                        const SizedBox(width: 12),
                        Text(
                          tr(f.name),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      tr(f.detail),
                      style: const TextStyle(fontSize: 15, height: 1.4),
                    ),
                  ],
                ),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(f.icon, size: 46, color: AppColors.primary),
                const SizedBox(height: 10),
                Text(
                  tr(f.name),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
