import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/metro_data.dart';
import '../l10n/strings.dart';
import '../services/route_finder.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/app_drawer.dart';
import '../widgets/common.dart';
import 'alerts_screen.dart';
import 'fare_calculator_screen.dart';
import 'metro_map_screen.dart';
import 'nearby_stations_screen.dart';
import 'route_results_screen.dart';
import 'station_info_screen.dart';
import 'train_timings_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomeDashboard(),
      const MetroMapScreen(embedded: true),
      const AlertsScreen(embedded: true),
    ];
    return Scaffold(
      key: _scaffoldKey,
      drawer: const AppDrawer(),
      body: IndexedStack(index: _tab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        backgroundColor: Colors.white,
        indicatorColor: AppColors.primaryLight,
        height: 66,
        onDestinationSelected: (i) {
          if (i == 3) {
            _scaffoldKey.currentState?.openDrawer();
            return;
          }
          setState(() => _tab = i);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(
              Icons.home_rounded,
              color: AppColors.primary,
            ),
            label: tr('Home'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.map_outlined),
            selectedIcon: const Icon(
              Icons.map_rounded,
              color: AppColors.primary,
            ),
            label: tr('Map'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.notifications_none_rounded),
            selectedIcon: const Icon(
              Icons.notifications_rounded,
              color: AppColors.primary,
            ),
            label: tr('Alerts'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.more_horiz_rounded),
            label: tr('More'),
          ),
        ],
      ),
    );
  }
}

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: ListenableBuilder(
        listenable: state,
        builder: (context, _) => Stack(
          children: [
            ListView(
              padding: EdgeInsets.zero,
              children: [
                const _Hero(),
                Transform.translate(
                  offset: const Offset(0, -56),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _JourneyCard(state: state),
                        if (state.recentStations.isNotEmpty) ...[
                          const SizedBox(height: 22),
                          _RecentStations(state: state),
                        ],
                        const SizedBox(height: 22),
                        _SectionHeader(tr('Quick actions')),
                        const SizedBox(height: 12),
                        const _FeatureGrid(),
                        const SizedBox(height: 22),
                        const _ServiceStatusCard(),
                        const SizedBox(height: 22),
                        _SectionHeader(
                          tr('Metro lines'),
                          action: tr('View map'),
                          onAction: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const MetroMapScreen(),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const _LinesStrip(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // Keeps the white status-bar icons readable while scrolling.
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: MediaQuery.paddingOf(context).top,
              child: const ColoredBox(color: Color(0xFF1A4CC4)),
            ),
          ],
        ),
      ),
    );
  }
}

String _greeting() {
  final h = DateTime.now().hour;
  if (h < 5) return tr('Good night');
  if (h < 12) return tr('Good morning');
  if (h < 17) return tr('Good afternoon');
  return tr('Good evening');
}

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(8, top + 4, 8, 84),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      color: Colors.white,
                      icon: const Icon(Icons.menu_rounded),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                    const SizedBox(width: 2),
                    Container(
                      padding: const EdgeInsets.all(1.5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: const AppLogo(size: 34),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        tr('Delhi Metro Mitra'),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const _LanguageToggle(),
                    IconButton(
                      color: Colors.white,
                      tooltip: tr('Alerts'),
                      icon: const Icon(Icons.notifications_none_rounded),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const AlertsScreen()),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 18, 12, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_greeting()} 👋',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        tr('Where are you travelling today?'),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          height: 1.2,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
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

/// One-tap English ⇄ Hindi switch in the home header.
class _LanguageToggle extends StatelessWidget {
  const _LanguageToggle();

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    final next = state.isHindi ? AppLanguage.en : AppLanguage.hi;
    return Tooltip(
      message: tr('Change language'),
      child: Material(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => state.setLanguage(next),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.translate_rounded,
                  size: 17,
                  color: Colors.white,
                ),
                const SizedBox(width: 6),
                Text(
                  next.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _JourneyCard extends StatelessWidget {
  final AppState state;
  const _JourneyCard({required this.state});

  @override
  Widget build(BuildContext context) {
    final from = state.from, to = state.to;
    final route = from != null && to != null && from != to
        ? RouteFinder.bestRoute(from, to)
        : null;
    final fare = route == null ? null : FareService.fareForRoute(route);

    return FromToSelector(
      from: from,
      to: to,
      onFrom: state.setFrom,
      onTo: state.setTo,
      onSwap: state.swap,
      footer: Column(
        children: [
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            alignment: Alignment.topCenter,
            child: route == null
                ? const SizedBox(width: double.infinity, height: 12)
                : Container(
                    width: double.infinity,
                    margin: const EdgeInsets.fromLTRB(0, 12, 0, 12),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        _Pill(Icons.schedule_rounded, minutes(route.minutes)),
                        _Pill(
                          Icons.currency_rupee_rounded,
                          fare == null ? tr('n/a') : '$fare',
                        ),
                        _Pill(
                          Icons.linear_scale_rounded,
                          tr('{n} stops', {'n': route.stationCount}),
                        ),
                        _Pill(
                          Icons.transfer_within_a_station_rounded,
                          '${route.interchanges}',
                        ),
                      ],
                    ),
                  ),
          ),
          FilledButton.icon(
            onPressed: () => openRouteIfValid(
              context,
              from,
              to,
              (f, t) => RouteResultsScreen(from: f, to: t),
            ),
            icon: const Icon(Icons.search_rounded),
            label: Text(tr('Find Route')),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final IconData icon;
  final String text;
  const _Pill(this.icon, this.text);

  @override
  Widget build(BuildContext context) => Expanded(
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 16, color: AppColors.primary),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    ),
  );
}

class _SectionHeader extends StatelessWidget {
  final String text;
  final String? action;
  final VoidCallback? onAction;
  const _SectionHeader(this.text, {this.action, this.onAction});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(
          text,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),
      ),
      if (action != null)
        GestureDetector(
          onTap: onAction,
          child: Text(
            action!,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
              fontSize: 13.5,
            ),
          ),
        ),
    ],
  );
}

class _RecentStations extends StatelessWidget {
  final AppState state;
  const _RecentStations({required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(tr('Recent stations')),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            children: [
              for (final s in state.recentStations)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Material(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                      side: const BorderSide(color: AppColors.border),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(30),
                      // Fill the empty field first: From, then To.
                      onTap: () => state.from == null
                          ? state.setFrom(s)
                          : state.setTo(s),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 9,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.history_rounded,
                              size: 16,
                              color: AppColors.muted,
                            ),
                            const SizedBox(width: 6),
                            StationText(
                              s,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FeatureGrid extends StatelessWidget {
  const _FeatureGrid();

  @override
  Widget build(BuildContext context) {
    final items = <(String, IconData, Color, Widget Function())>[
      (
        'Fare',
        Icons.currency_rupee_rounded,
        const Color(0xFFF08A24),
        () => const FareCalculatorScreen(),
      ),
      (
        'Timings',
        Icons.schedule_rounded,
        const Color(0xFF7B4DD8),
        () => const TrainTimingsScreen(),
      ),
      (
        'Metro Map',
        Icons.map_rounded,
        AppColors.success,
        () => const MetroMapScreen(),
      ),
      (
        'Nearby',
        Icons.near_me_rounded,
        const Color(0xFFE0457B),
        () => const NearbyStationsScreen(),
      ),
      (
        'Station Info',
        Icons.info_rounded,
        const Color(0xFF0F9BB5),
        () => const StationInfoScreen(),
      ),
    ];
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.05,
      children: [
        for (final (label, icon, color, page) in items)
          Material(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: const BorderSide(color: AppColors.border),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () => Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => page())),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(icon, color: color, size: 25),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Text(
                      tr(label),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// Whether trains are running right now, from typical first/last train times.
class _ServiceStatusCard extends StatelessWidget {
  const _ServiceStatusCard();

  @override
  Widget build(BuildContext context) {
    final now = TimeOfDay.now();
    final mins = now.hour * 60 + now.minute;
    final running = mins >= 5 * 60 + 30 && mins < 23 * 60 + 30;
    final color = running ? AppColors.success : AppColors.danger;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              running ? Icons.train_rounded : Icons.nights_stay_rounded,
              color: color,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        running
                            ? tr('Metro is running')
                            : tr('Metro service closed'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  running
                      ? tr('Last trains leave terminals around 11:00–11:30 PM')
                      : tr('First trains from about 5:30 AM'),
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            children: const [
              Icon(Icons.support_agent_rounded, color: AppColors.primary),
              Text(
                '155370',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LinesStrip extends StatelessWidget {
  const _LinesStrip();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final l in MetroData.displayLines)
          Material(
            color: l.color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(30),
            child: InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () => Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const MetroMapScreen())),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    LineDot(color: l.color, size: 10),
                    const SizedBox(width: 6),
                    Text(
                      tr(l.name),
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
