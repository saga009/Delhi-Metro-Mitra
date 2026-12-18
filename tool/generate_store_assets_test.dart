// Renders the Play Store icon (512×512) and feature graphic (1024×500).
//
// Run with:  flutter test tool/generate_store_assets_test.dart
//
// Fonts are loaded from the Flutter SDK (Roboto) and macOS (Kohinoor, for
// Devanagari) only to draw these PNGs; nothing is bundled into the app.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:delhi_metro_mitra/widgets/app_icon_painter.dart';

const _out = 'play_store';

Future<void> _loadFont(String family, String path) async {
  final bytes = File(path).readAsBytesSync();
  final loader = FontLoader(family)
    ..addFont(Future.value(ByteData.view(bytes.buffer)));
  await loader.load();
}

Future<void> _write(
  String path,
  int w,
  int h,
  void Function(ui.Canvas, Size) paint,
) async {
  final recorder = ui.PictureRecorder();
  paint(ui.Canvas(recorder), Size(w.toDouble(), h.toDouble()));
  final image = await recorder.endRecording().toImage(w, h);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  File(path)
    ..createSync(recursive: true)
    ..writeAsBytesSync(bytes!.buffer.asUint8List());
}

void _text(
  ui.Canvas c,
  String text,
  Offset at, {
  required String family,
  required double size,
  FontWeight weight = FontWeight.w400,
  Color color = const Color(0xFFFFFFFF),
  double maxWidth = 1000,
}) {
  final tp = TextPainter(
    text: TextSpan(
      text: text,
      style: TextStyle(
        fontFamily: family,
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: 1.15,
      ),
    ),
    textDirection: TextDirection.ltr,
  )..layout(maxWidth: maxWidth);
  tp.paint(c, at);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('generate Play Store assets', () async {
    final sdk =
        Platform.environment['FLUTTER_ROOT'] ??
        '${Platform.environment['HOME']}/flutter';
    await _loadFont(
      'RobotoBold',
      '$sdk/bin/cache/artifacts/material_fonts/Roboto-Bold.ttf',
    );
    await _loadFont(
      'Roboto',
      '$sdk/bin/cache/artifacts/material_fonts/Roboto-Medium.ttf',
    );
    await _loadFont('Hindi', '/System/Library/Fonts/Kohinoor.ttc');

    // Icon: full square — Google Play applies its own rounded mask.
    await _write('$_out/app_icon_512.png', 512, 512, (c, s) {
      final r = Offset.zero & s;
      AppIconArt.paintBackground(c, r);
      AppIconArt.paintTrain(c, r.deflate(s.width * 0.06));
    });

    // Feature graphic: train on the left, name and tagline on the right.
    await _write('$_out/feature_graphic_1024x500.png', 1024, 500, (c, s) {
      final r = Offset.zero & s;
      AppIconArt.paintBackground(c, r);

      // Soft glow behind the train.
      c.drawCircle(
        const Offset(230, 250),
        210,
        Paint()..color = const Color(0x1AFFFFFF),
      );
      AppIconArt.paintTrain(
        c,
        Rect.fromCenter(
          center: const Offset(230, 250),
          width: 400,
          height: 400,
        ),
      );

      const x = 470.0;
      _text(
        c,
        'Metro Mitra',
        const Offset(x, 112),
        family: 'RobotoBold',
        size: 76,
        weight: FontWeight.w700,
      );
      _text(
        c,
        'मेट्रो मित्र',
        const Offset(x, 204),
        family: 'Hindi',
        size: 44,
        weight: FontWeight.w600,
        color: const Color(0xFFDDE6FF),
      );
      _text(
        c,
        'Delhi Metro routes, fares, map & gates',
        const Offset(x, 290),
        family: 'Roboto',
        size: 27,
        color: const Color(0xFFE8EEFF),
        maxWidth: 530,
      );
      _text(
        c,
        'हिंदी और English में',
        const Offset(x, 332),
        family: 'Hindi',
        size: 27,
        color: const Color(0xFFE8EEFF),
      );

      // Line-colour stripe along the bottom.
      final seg = s.width / AppIconArt.lineColours.length;
      for (var i = 0; i < AppIconArt.lineColours.length; i++) {
        c.drawRect(
          Rect.fromLTWH(i * seg, s.height - 14, seg + 1, 14),
          Paint()..color = AppIconArt.lineColours[i],
        );
      }
    });
  });
}
