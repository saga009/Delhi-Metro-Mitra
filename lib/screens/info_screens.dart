import 'package:flutter/material.dart';

import '../l10n/strings.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'station_info_screen.dart';

/// Generic list page used by the drawer's informational sections.
class _InfoListPage extends StatelessWidget {
  final String title;
  final String? intro;
  final List<(IconData, String, String, String?)>
  items; // icon, title, body, station
  const _InfoListPage({required this.title, this.intro, required this.items});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SubPageAppBar(title: tr(title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          if (intro != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Text(
                tr(intro!),
                style: const TextStyle(color: AppColors.muted, height: 1.4),
              ),
            ),
          for (final (icon, t, body, station) in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AppCard(
                onTap: station == null
                    ? null
                    : () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => StationInfoScreen(station: station),
                        ),
                      ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconBadge(icon: icon, color: AppColors.primary),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tr(t),
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(tr(body), style: const TextStyle(height: 1.35)),
                        ],
                      ),
                    ),
                    if (station != null)
                      const Icon(Icons.chevron_right_rounded),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class SmartCardScreen extends StatelessWidget {
  const SmartCardScreen({super.key});

  @override
  Widget build(BuildContext context) => const _InfoListPage(
    title: 'Smart Card Recharge',
    intro: 'Recharge your Delhi Metro smart card using any of these options.',
    items: [
      (
        Icons.phone_android_rounded,
        'DMRC Momentum 2.0 app',
        'Official DMRC app – recharge online, then tap the card at the AVM/gate to update balance.',
        null,
      ),
      (
        Icons.account_balance_wallet_rounded,
        'UPI / wallet apps',
        'Popular payment apps support DMRC card recharge under Metro / Transit.',
        null,
      ),
      (
        Icons.point_of_sale_rounded,
        'Ticket vending machines',
        'Recharge with cash, card or UPI at TVMs inside stations.',
        null,
      ),
      (
        Icons.support_agent_rounded,
        'Customer care centre',
        'Recharge at the station counter with cash or card.',
        null,
      ),
      (
        Icons.percent_rounded,
        'Smart card benefit',
        'Smart card users get a discount on every journey compared to tokens.',
        null,
      ),
    ],
  );
}

class WhatsAppTicketScreen extends StatelessWidget {
  const WhatsAppTicketScreen({super.key});

  @override
  Widget build(BuildContext context) => const _InfoListPage(
    title: 'WhatsApp Ticket',
    intro: 'Buy QR tickets on WhatsApp in a few steps.',
    items: [
      (
        Icons.chat_rounded,
        '1. Say "Hi"',
        'Send "Hi" to the official DMRC WhatsApp number 9650855800.',
        null,
      ),
      (
        Icons.translate_rounded,
        '2. Choose language',
        'Select English or Hindi and choose "Buy ticket".',
        null,
      ),
      (
        Icons.place_rounded,
        '3. Select stations',
        'Pick source and destination stations and the number of tickets.',
        null,
      ),
      (
        Icons.payments_rounded,
        '4. Pay',
        'Pay using UPI, card or net banking.',
        null,
      ),
      (
        Icons.qr_code_2_rounded,
        '5. Scan QR at the gate',
        'The QR ticket arrives in the chat. Scan it at the AFC gate to enter and exit.',
        null,
      ),
    ],
  );
}

class TouristPlacesScreen extends StatelessWidget {
  const TouristPlacesScreen({super.key});

  @override
  Widget build(BuildContext context) => const _InfoListPage(
    title: 'Tourist Places',
    intro:
        'Popular destinations and the nearest metro station. Tap to view station info.',
    items: [
      (
        Icons.account_balance_rounded,
        'India Gate',
        'Nearest: Central Secretariat / Khan Market',
        'Central Secretariat',
      ),
      (
        Icons.fort_rounded,
        'Red Fort',
        'Nearest: Lal Qila (Violet Line)',
        'Lal Qila',
      ),
      (
        Icons.mosque_rounded,
        'Jama Masjid',
        'Nearest: Jama Masjid (Violet Line)',
        'Jama Masjid',
      ),
      (
        Icons.storefront_rounded,
        'Chandni Chowk',
        'Nearest: Chandni Chowk (Yellow Line)',
        'Chandni Chowk',
      ),
      (
        Icons.location_city_rounded,
        'Connaught Place',
        'Nearest: Rajiv Chowk (Yellow & Blue)',
        'Rajiv Chowk',
      ),
      (
        Icons.temple_hindu_rounded,
        'Akshardham',
        'Nearest: Akshardham (Blue Line)',
        'Akshardham',
      ),
      (
        Icons.spa_rounded,
        'Lotus Temple',
        'Nearest: Kalkaji Mandir (Violet & Magenta)',
        'Kalkaji Mandir',
      ),
      (
        Icons.castle_rounded,
        'Qutub Minar',
        'Nearest: Qutab Minar (Yellow Line)',
        'Qutab Minar',
      ),
      (
        Icons.park_rounded,
        "Humayun's Tomb",
        'Nearest: JLN Stadium (Violet Line)',
        'JLN Stadium',
      ),
      (
        Icons.shopping_bag_rounded,
        'Dilli Haat',
        'Nearest: Dilli Haat - INA (Yellow & Pink)',
        'Dilli Haat - INA',
      ),
      (
        Icons.nature_people_rounded,
        'Hauz Khas Village',
        'Nearest: Hauz Khas (Yellow & Magenta)',
        'Hauz Khas',
      ),
      (
        Icons.account_balance_rounded,
        'Raj Ghat',
        'Nearest: Delhi Gate (Violet Line)',
        'Delhi Gate',
      ),
    ],
  );
}

class TravelTipsScreen extends StatelessWidget {
  const TravelTipsScreen({super.key});

  @override
  Widget build(BuildContext context) => const _InfoListPage(
    title: 'Travel Tips',
    items: [
      (
        Icons.credit_card_rounded,
        'Use a smart card or QR ticket',
        'Saves time at counters and gives a discount on every trip.',
        null,
      ),
      (
        Icons.woman_rounded,
        'Ladies coach',
        'The first coach in the direction of travel is reserved for women.',
        null,
      ),
      (
        Icons.escalator_rounded,
        'Escalator etiquette',
        'Stand on the left, keep the right side free for people walking.',
        null,
      ),
      (
        Icons.door_sliding_rounded,
        'Let passengers alight first',
        'Wait beside the doors, not in front of them.',
        null,
      ),
      (
        Icons.access_time_rounded,
        'Avoid peak hours',
        'Trains are most crowded around 8–11 AM and 5–8 PM on weekdays.',
        null,
      ),
      (
        Icons.luggage_rounded,
        'Travel light',
        'Large luggage may not be allowed; keep bags within permitted size.',
        null,
      ),
      (
        Icons.event_seat_rounded,
        'Reserved seats',
        'Offer reserved seats to senior citizens, persons with disabilities and pregnant women.',
        null,
      ),
    ],
  );
}

class ParkingRatesScreen extends StatelessWidget {
  const ParkingRatesScreen({super.key});

  @override
  Widget build(BuildContext context) => const _InfoListPage(
    title: 'Parking Rates',
    intro:
        'Indicative charges. Actual rates vary by station and parking '
        'operator – check signage at the parking lot.',
    items: [
      (
        Icons.two_wheeler_rounded,
        'Two-wheeler',
        'Low fixed charge for up to 6 hours; higher slab beyond that. Monthly passes available at many stations.',
        null,
      ),
      (
        Icons.directions_car_rounded,
        'Car',
        'Fixed charge for up to 6 hours; higher slab up to 12 hours. Monthly passes available at many stations.',
        null,
      ),
      (
        Icons.pedal_bike_rounded,
        'Bicycle',
        'Nominal or free parking at many stations.',
        null,
      ),
      (
        Icons.nightlight_round,
        'Overnight',
        'Overnight parking is charged separately where permitted.',
        null,
      ),
    ],
  );
}

class BannedItemsScreen extends StatelessWidget {
  const BannedItemsScreen({super.key});

  @override
  Widget build(BuildContext context) => const _InfoListPage(
    title: 'Banned Items',
    intro: 'Items not allowed inside Delhi Metro (as per DMRC / CISF rules).',
    items: [
      (
        Icons.local_fire_department_rounded,
        'Flammable items',
        'Petrol, kerosene, gas cylinders, fireworks and similar inflammable goods.',
        null,
      ),
      (
        Icons.dangerous_rounded,
        'Explosives & firearms',
        'Arms, ammunition and explosives of any kind.',
        null,
      ),
      (
        Icons.content_cut_rounded,
        'Sharp objects',
        'Knives, swords, daggers and other sharp-edged weapons.',
        null,
      ),
      (
        Icons.science_rounded,
        'Corrosive chemicals',
        'Acids and other corrosive or toxic substances.',
        null,
      ),
      (
        Icons.pets_rounded,
        'Animals & birds',
        'Live animals or birds are not allowed (except permitted service dogs).',
        null,
      ),
      (
        Icons.no_food_rounded,
        'Offensive goods',
        'Items with a strong odour, dead animals, or anything that may cause nuisance.',
        null,
      ),
      (
        Icons.luggage_rounded,
        'Oversized luggage',
        'Luggage is limited by weight and size; very large bags are not permitted.',
        null,
      ),
    ],
  );
}

class RailwayStationsScreen extends StatelessWidget {
  const RailwayStationsScreen({super.key});

  @override
  Widget build(BuildContext context) => const _InfoListPage(
    title: 'Railway Stations',
    intro: 'Metro access to major railway stations in Delhi.',
    items: [
      (
        Icons.train_rounded,
        'New Delhi Railway Station',
        'New Delhi (Yellow Line & Airport Express)',
        'New Delhi',
      ),
      (
        Icons.train_rounded,
        'Old Delhi (Delhi Junction)',
        'Chandni Chowk (Yellow Line)',
        'Chandni Chowk',
      ),
      (
        Icons.train_rounded,
        'Hazrat Nizamuddin',
        'Sarai Kale Khan - Nizamuddin (Pink Line)',
        'Sarai Kale Khan - Nizamuddin',
      ),
      (
        Icons.train_rounded,
        'Anand Vihar Terminal',
        'Anand Vihar ISBT (Blue & Pink)',
        'Anand Vihar ISBT',
      ),
      (
        Icons.train_rounded,
        'Delhi Sarai Rohilla',
        'Shastri Nagar (Red Line)',
        'Shastri Nagar',
      ),
      (
        Icons.train_rounded,
        'Delhi Cantt',
        'Delhi Cantt (Pink Line)',
        'Delhi Cantt',
      ),
    ],
  );
}
