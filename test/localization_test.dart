import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:delhi_metro_mitra/data/metro_data.dart';
import 'package:delhi_metro_mitra/data/station_names_hi.dart';
import 'package:delhi_metro_mitra/l10n/hindi_strings.dart';
import 'package:delhi_metro_mitra/l10n/strings.dart';
import 'package:delhi_metro_mitra/main.dart';
import 'package:delhi_metro_mitra/screens/route_results_screen.dart';
import 'package:delhi_metro_mitra/screens/station_gates_screen.dart';
import 'package:delhi_metro_mitra/state/app_state.dart';
import 'package:delhi_metro_mitra/theme/app_theme.dart';
import 'package:delhi_metro_mitra/widgets/common.dart';

final _devanagari = RegExp(r'[ऀ-ॿ]');

void main() {
  final state = AppState.instance;
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    state.language = AppLanguage.en;
  });
  tearDown(() => state.language = AppLanguage.en);

  test('every station has a Hindi name in Devanagari', () {
    for (final name in MetroData.stations.keys) {
      final hi = stationNamesHi[name];
      expect(hi, isNotNull, reason: name);
      expect(hi, matches(_devanagari), reason: name);
      // Western digits, as on DMRC signage.
      expect(hi, isNot(matches(RegExp(r'[०-९]'))), reason: name);
    }
  });

  test('Hindi strings keep their placeholders', () {
    final placeholder = RegExp(r'\{\w+\}');
    for (final e in hindiStrings.entries) {
      Set<String> of(String s) =>
          placeholder.allMatches(s).map((m) => m[0]!).toSet();
      expect(of(e.value), of(e.key), reason: e.key);
    }
  });

  test('gate data only refers to real stations and has gate numbers', () {
    // DMRC publishes gates for every station except Rohini West.
    final without = MetroData.stations.keys
        .where((s) => !stationGates.containsKey(s))
        .toList();
    expect(without, ['Rohini West']);
    for (final e in stationGates.entries) {
      expect(MetroData.stations.containsKey(e.key), isTrue, reason: e.key);
      expect(e.value, isNotEmpty, reason: e.key);
      for (final g in e.value) {
        expect(g.number, isNotEmpty, reason: e.key);
        expect(g.exitTo, isNotNull, reason: '${e.key} gate ${g.number}');
        if (g.exitToHi != null) {
          expect(g.exitToHi, matches(_devanagari), reason: e.key);
        }
      }
    }
    expect(stationGates['Rajiv Chowk']!.length, 8);
  });

  test('tr translates, fills placeholders and falls back to English', () {
    expect(tr('Gate {n}', {'n': 3}), 'Gate 3');
    state.language = AppLanguage.hi;
    expect(tr('Gate {n}', {'n': 3}), 'गेट 3');
    expect(tr('Some untranslated text'), 'Some untranslated text');
    expect(stationName('Rajiv Chowk'), 'राजीव चौक');
    expect(stationAltName('Rajiv Chowk'), 'Rajiv Chowk');
  });

  testWidgets('language toggle switches the whole app and is saved', (
    tester,
  ) async {
    await tester.pumpWidget(const MetroApp());
    expect(find.text('Find Route'), findsOneWidget);

    await tester.tap(find.text('हिंदी'));
    await tester.pumpAndSettle();
    expect(find.text('रूट खोजें'), findsOneWidget);
    expect(find.text('Find Route'), findsNothing);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(AppState.languageKey), 'hi');

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Find Route'), findsOneWidget);
  });

  testWidgets('quick actions no longer include Route Planner', (tester) async {
    await tester.pumpWidget(const MetroApp());
    expect(find.text('Route Planner'), findsNothing);
    expect(find.text('Fare'), findsOneWidget);
    expect(find.text('Station Info'), findsOneWidget);
  });

  testWidgets('station picker finds stations by Hindi name', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const StationPickerPage(title: 'Pick'),
      ),
    );
    await tester.enterText(find.byType(TextField), 'राजीव');
    await tester.pumpAndSettle();
    expect(find.text('Rajiv Chowk'), findsOneWidget);
    expect(find.text('राजीव चौक'), findsOneWidget);
  });

  testWidgets('route results show station names in both languages', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const RouteResultsScreen(from: 'Rajiv Chowk', to: 'Hauz Khas'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Rajiv Chowk'), findsWidgets);
    expect(find.text('राजीव चौक'), findsWidgets);
    expect(find.text('Board at'), findsWidgets);
    expect(find.text('Get off at'), findsWidgets);
  });

  testWidgets('gates screen lists every gate of the station', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const StationGatesScreen(station: 'Rajiv Chowk'),
      ),
    );
    await tester.pumpAndSettle();
    final n = stationGates['Rajiv Chowk']!.length;
    expect(find.text('$n gates at this station'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('8'), 300);
    expect(find.text('8'), findsOneWidget);
  });
}
