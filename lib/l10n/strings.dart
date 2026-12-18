import '../data/station_names_hi.dart';
import '../state/app_state.dart';
import 'hindi_strings.dart';

/// Translates an English UI string into the current app language.
///
/// The English text is the lookup key, so untranslated strings fall back to
/// English. `{name}` placeholders are filled from [args]:
/// `tr('Towards {station}', {'station': s})`.
String tr(String en, [Map<String, Object> args = const {}]) {
  var s = AppState.instance.isHindi ? (hindiStrings[en] ?? en) : en;
  args.forEach((k, v) => s = s.replaceAll('{$k}', '$v'));
  return s;
}

/// Hindi name of a station, or the English name if none is known.
String stationHi(String en) => stationNamesHi[en] ?? en;

/// Station name in the current app language (shown first / larger).
String stationName(String en) => AppState.instance.isHindi ? stationHi(en) : en;

/// Station name in the *other* language (shown second / smaller), or null
/// when both are identical.
String? stationAltName(String en) {
  final alt = AppState.instance.isHindi ? en : stationHi(en);
  return alt == stationName(en) ? null : alt;
}

/// Both names on one line, e.g. "Rajiv Chowk · राजीव चौक".
String stationBoth(String en) {
  final alt = stationAltName(en);
  return alt == null ? stationName(en) : '${stationName(en)} · $alt';
}

/// "{n} min" etc. with a translated unit.
String minutes(num n) => tr('{n} min', {'n': n});
