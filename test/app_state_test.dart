import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:delhi_metro_mitra/state/app_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final state = AppState.instance;

  test('loads saved recent stations and drops unknown names', () async {
    SharedPreferences.setMockInitialValues({
      AppState.recentKey: ['Hauz Khas', 'Not A Station', 'Saket'],
    });
    await state.load();
    expect(state.recentStations, ['Hauz Khas', 'Saket']);
  });

  test('selecting stations saves them, newest first, capped', () async {
    SharedPreferences.setMockInitialValues({});
    await state.load();
    for (final s in [
      'Rithala',
      'Saket',
      'Akshardham',
      'Vaishali',
      'ITO',
      'Palam',
      'Munirka',
      'Saket',
    ]) {
      state.setTo(s);
    }
    await Future<void>.delayed(Duration.zero);
    final saved = (await SharedPreferences.getInstance()).getStringList(
      AppState.recentKey,
    );
    expect(saved, state.recentStations);
    expect(saved!.first, 'Saket');
    expect(saved.length, AppState.maxRecent);
    expect(saved.where((s) => s == 'Saket').length, 1);
  });

  test('starts with no From/To selected, restores settings', () async {
    state.clearRoute();
    SharedPreferences.setMockInitialValues({
      'last_from': 'Rithala', // written by older app versions
      'last_to': 'Saket',
      AppState.serviceAlertsKey: false,
      AppState.holidayFaresKey: true,
    });
    await state.load();
    expect(state.from, isNull);
    expect(state.to, isNull);
    expect(state.hasRoute, isFalse);
    expect(state.fromOrFallback, AppState.fallbackStation);
    expect(state.serviceAlerts, isFalse);
    expect(state.holidayFaresByDefault, isTrue);
  });

  test('changing From/To and swapping works; settings are saved', () async {
    SharedPreferences.setMockInitialValues({});
    await state.load();
    state.setFrom('ITO');
    state.setTo('Vaishali');
    state.swap();
    expect(state.from, 'Vaishali');
    expect(state.to, 'ITO');
    state.setServiceAlerts(false);
    state.setHolidayFaresByDefault(true);
    await Future<void>.delayed(Duration.zero);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(AppState.serviceAlertsKey), isFalse);
    expect(prefs.getBool(AppState.holidayFaresKey), isTrue);
  });

  test('saved values using an old station name load as the new name', () async {
    SharedPreferences.setMockInitialValues({
      AppState.recentKey: ['Mayur Vihar Pocket I', 'Saket'],
    });
    await state.load();
    expect(state.recentStations, ['Shree Ram Mandir Mayur Vihar', 'Saket']);
  });
}
