import 'package:flutter/material.dart';

import '../screens/info_screens.dart';
import '../screens/settings_screen.dart';
import '../l10n/strings.dart';
import '../theme/app_theme.dart';
import 'common.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <(String, IconData, Color, Widget Function()?)>[
      (
        'Smart Card Recharge',
        Icons.bolt_rounded,
        AppColors.primaryDark,
        () => const SmartCardScreen(),
      ),
      (
        'WhatsApp Ticket',
        Icons.chat_rounded,
        const Color(0xFF25D366),
        () => const WhatsAppTicketScreen(),
      ),
      (
        'Tourist Places',
        Icons.photo_camera_rounded,
        AppColors.primaryDark,
        () => const TouristPlacesScreen(),
      ),
      (
        'Travel Tips',
        Icons.lightbulb_rounded,
        const Color(0xFFFFB300),
        () => const TravelTipsScreen(),
      ),
      (
        'Parking Rates',
        Icons.directions_car_rounded,
        AppColors.text,
        () => const ParkingRatesScreen(),
      ),
      (
        'Banned Items',
        Icons.block_rounded,
        AppColors.danger,
        () => const BannedItemsScreen(),
      ),
      (
        'Railway Stations',
        Icons.train_rounded,
        AppColors.primary,
        () => const RailwayStationsScreen(),
      ),
      (
        'Settings',
        Icons.settings_rounded,
        AppColors.text,
        () => const SettingsScreen(),
      ),
      ('Rate App', Icons.star_rounded, const Color(0xFFFFB300), null),
    ];

    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(20)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(gradient: AppColors.heroGradient),
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.paddingOf(context).top + 16,
              8,
              22,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const AppLogo(size: 48),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tr('Delhi Metro Mitra'),
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          tr('Travel Smart, Travel Easy'),
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                IconButton(
                  color: Colors.white,
                  tooltip: tr('Close'),
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                for (final (label, icon, color, page) in items)
                  ListTile(
                    leading: IconBadge(icon: icon, color: color, size: 38),
                    title: Text(
                      tr(label),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.muted,
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    visualDensity: const VisualDensity(vertical: -0.5),
                    onTap: () {
                      Navigator.of(context).pop();
                      if (page == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              tr(
                                'Thanks! Rating opens once the app is live on Play Store.',
                              ),
                            ),
                          ),
                        );
                        return;
                      }
                      Navigator.of(
                        context,
                      ).push(MaterialPageRoute(builder: (_) => page()));
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
