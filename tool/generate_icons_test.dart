// Renders the launcher icons from AppIconArt.
//
// Run with:  flutter test tool/generate_icons_test.dart
//
// Writes the legacy mipmap icons, the adaptive-icon foreground layers and a
// 512 px Play Store icon. Re-run after changing lib/widgets/app_icon_painter.dart.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:delhi_metro_mitra/widgets/app_icon_painter.dart';

const _res = 'android/app/src/main/res';

/// Legacy icon is 48dp; adaptive layers are 108dp.
const _densities = {
  'mdpi': 1.0,
  'hdpi': 1.5,
  'xhdpi': 2.0,
  'xxhdpi': 3.0,
  'xxxhdpi': 4.0,
};

Future<void> _write(
  String path,
  int size,
  void Function(ui.Canvas, Rect) paint,
) async {
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  paint(canvas, Rect.fromLTWH(0, 0, size.toDouble(), size.toDouble()));
  final image = await recorder.endRecording().toImage(size, size);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  final file = File(path)..createSync(recursive: true);
  file.writeAsBytesSync(bytes!.buffer.asUint8List());
}

void legacy(ui.Canvas c, Rect r) {
  AppIconArt.paintBackground(c, r, radius: r.width * 0.22);
  AppIconArt.paintTrain(c, r);
}

void main() {
  test('generate launcher icons', () async {
    for (final e in _densities.entries) {
      final dir = '$_res/mipmap-${e.key}';
      await _write('$dir/ic_launcher.png', (48 * e.value).round(), legacy);
      // Adaptive foreground: art inside the central 72dp of 108dp so the
      // launcher's mask never clips it.
      await _write(
        '$dir/ic_launcher_foreground.png',
        (108 * e.value).round(),
        (c, r) => AppIconArt.paintTrain(c, r.deflate(r.width * 0.19)),
      );
    }
    await _write('tool/icon_preview/play_store_512.png', 512, legacy);
    await _write('tool/icon_preview/icon_1024.png', 1024, legacy);
  });
}
