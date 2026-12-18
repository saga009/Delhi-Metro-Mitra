import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/metro_data.dart';

/// Languages the app UI can be shown in. Station names are always shown in
/// both scripts; this picks which one comes first and the UI language.
enum AppLanguage {
  en('en', 'English'),
  hi('hi', 'हिंदी');

  final String code;
  final String label;
  const AppLanguage(this.code, this.label);
}

/// App state shared across screens. Recent stations, the last From/To pair
/// and settings are saved on the device.
class AppState extends ChangeNotifier {
  AppState._();
  static final AppState instance = AppState._();

  static const recentKey = 'recent_stations';
  static const serviceAlertsKey = 'setting_service_alerts';
  static const holidayFaresKey = 'setting_holiday_fares';
  static const languageKey = 'setting_language';

  static const maxRecent = 6;

  /// Station used by screens that need *some* reference station (timings,
  /// nearby) when the user has not picked a From station yet.
  static const fallbackStation = 'Rajiv Chowk';
  static const defaultRecent = ['Rajiv Chowk', 'Kashmere Gate', 'New Delhi'];

  /// Nothing is pre-selected: the user picks both stations every session.
  String? from;
  String? to;

  bool get hasRoute => from != null && to != null;
  String get fromOrFallback => from ?? fallbackStation;
  final List<String> recentStations = [...defaultRecent];

  bool serviceAlerts = true;
  bool holidayFaresByDefault = false;
  AppLanguage language = AppLanguage.en;
  bool get isHindi => language == AppLanguage.hi;

  /// Loads saved values. Call once before `runApp`. Station names that no
  /// longer exist in the station data are ignored.
  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? current(String? s) => MetroData.renamedStations[s] ?? s;
      bool known(String? s) => s != null && MetroData.stations.containsKey(s);

      final saved = prefs.getStringList(recentKey);
      if (saved != null) {
        recentStations
          ..clear()
          ..addAll(
            saved
                .map(current)
                .whereType<String>()
                .where(known)
                .toSet()
                .take(maxRecent),
          );
      }

      serviceAlerts = prefs.getBool(serviceAlertsKey) ?? serviceAlerts;
      holidayFaresByDefault =
          prefs.getBool(holidayFaresKey) ?? holidayFaresByDefault;
      final code = prefs.getString(languageKey);
      language = AppLanguage.values.firstWhere(
        (l) => l.code == code,
        orElse: () => language,
      );
      notifyListeners();
    } catch (e) {
      debugPrint('Could not load saved state: $e');
    }
  }

  void setFrom(String s) {
    from = s;
    _addRecent(s);
    notifyListeners();
  }

  void setTo(String s) {
    to = s;
    _addRecent(s);
    notifyListeners();
  }

  void swap() {
    final t = from;
    from = to;
    to = t;
    notifyListeners();
  }

  void setServiceAlerts(bool v) {
    serviceAlerts = v;
    _write((p) => p.setBool(serviceAlertsKey, v));
    notifyListeners();
  }

  void setHolidayFaresByDefault(bool v) {
    holidayFaresByDefault = v;
    _write((p) => p.setBool(holidayFaresKey, v));
    notifyListeners();
  }

  void setLanguage(AppLanguage v) {
    if (v == language) return;
    language = v;
    _write((p) => p.setString(languageKey, v.code));
    notifyListeners();
  }

  void _addRecent(String s) {
    recentStations.remove(s);
    recentStations.insert(0, s);
    if (recentStations.length > maxRecent) recentStations.removeLast();
    final snapshot = List.of(recentStations);
    _write((p) => p.setStringList(recentKey, snapshot));
  }

  void clearRoute() {
    from = null;
    to = null;
    notifyListeners();
  }

  Future<void> _write(Future<bool> Function(SharedPreferences) op) async {
    try {
      await op(await SharedPreferences.getInstance());
    } catch (e) {
      debugPrint('Could not save state: $e');
    }
  }
}
