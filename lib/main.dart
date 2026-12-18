import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'screens/home_screen.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppState.instance.load();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MetroApp());
}

class MetroApp extends StatefulWidget {
  const MetroApp({super.key});

  @override
  State<MetroApp> createState() => _MetroAppState();
}

class _MetroAppState extends State<MetroApp> {
  final _state = AppState.instance;
  late AppLanguage _language = _state.language;

  @override
  void initState() {
    super.initState();
    _state.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    _state.removeListener(_onStateChanged);
    super.dispose();
  }

  /// UI strings are looked up with `tr()` at build time, so a language
  /// switch rebuilds every element — including const widgets and pages
  /// further down the navigation stack — without losing the stack.
  void _onStateChanged() {
    if (_state.language == _language) return;
    setState(() => _language = _state.language);
    void markAll(Element e) {
      e.markNeedsBuild();
      e.visitChildren(markAll);
    }

    (context as Element).visitChildren(markAll);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Delhi Metro Mitra',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      locale: Locale(_language.code),
      supportedLocales: [for (final l in AppLanguage.values) Locale(l.code)],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: const HomeShell(),
    );
  }
}
