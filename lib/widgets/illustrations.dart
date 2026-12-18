import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Header illustration: city skyline, India Gate-style arch and a metro train.
class CityHeader extends StatelessWidget {
  final double height;
  final bool showTrain;
  final bool showMonument;
  const CityHeader({
    super.key,
    this.height = 150,
    this.showTrain = true,
    this.showMonument = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        painter: _CityPainter(showTrain: showTrain, showMonument: showMonument),
      ),
    );
  }
}

class _CityPainter extends CustomPainter {
  final bool showTrain;
  final bool showMonument;
  _CityPainter({required this.showTrain, required this.showMonument});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;

    // Sky
    final sky = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFF3F6FC), Color(0xFFDCE8FB)],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, sky);

    // Far skyline
    final far = Paint()..color = const Color(0xFFBCD0F2);
    final rnd = math.Random(7);
    double x = 0;
    while (x < w) {
      final bw = 10 + rnd.nextDouble() * 18;
      final bh = h * (0.18 + rnd.nextDouble() * 0.35);
      canvas.drawRect(Rect.fromLTWH(x, h * 0.78 - bh, bw, bh), far);
      if (rnd.nextDouble() > 0.75) {
        canvas.drawRect(
          Rect.fromLTWH(x + bw / 2 - 1, h * 0.78 - bh - 12, 2, 12),
          far,
        );
      }
      x += bw + 2;
    }

    // Near skyline
    final near = Paint()..color = const Color(0xFF9DB8E6);
    x = 0;
    final rnd2 = math.Random(3);
    while (x < w * 0.7) {
      final bw = 14 + rnd2.nextDouble() * 20;
      final bh = h * (0.12 + rnd2.nextDouble() * 0.28);
      canvas.drawRect(Rect.fromLTWH(x, h * 0.8 - bh, bw, bh), near);
      x += bw + 6;
    }

    if (showMonument) _drawArch(canvas, Offset(w * 0.86, h * 0.8), h * 0.62);

    // Ground / viaduct
    canvas.drawRect(
      Rect.fromLTWH(0, h * 0.8, w, h * 0.2),
      Paint()..color = const Color(0xFFCAD6EA),
    );
    final beam = Paint()..color = const Color(0xFF8D9AB3);
    canvas.drawRect(Rect.fromLTWH(0, h * 0.8, w, 5), beam);
    for (double px = 20; px < w; px += 60) {
      canvas.drawRect(Rect.fromLTWH(px, h * 0.8, 8, h * 0.2), beam);
    }

    if (showTrain) {
      _drawTrain(canvas, Rect.fromLTWH(w * 0.02, h * 0.56, w * 0.62, h * 0.24));
    }
  }

  void _drawArch(Canvas canvas, Offset base, double height) {
    final p = Paint()..color = const Color(0xFFC9834B);
    final dark = Paint()..color = const Color(0xFFA5643A);
    final aw = height * 0.75;
    final left = base.dx - aw / 2;
    final top = base.dy - height;
    canvas.drawRect(
      Rect.fromLTWH(left, top + height * 0.22, aw, height * 0.78),
      p,
    );
    canvas.drawRect(
      Rect.fromLTWH(left - 3, top + height * 0.16, aw + 6, height * 0.08),
      dark,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        left + aw * 0.15,
        top + height * 0.05,
        aw * 0.7,
        height * 0.12,
      ),
      p,
    );
    canvas.drawRect(
      Rect.fromLTWH(left + aw * 0.3, top, aw * 0.4, height * 0.06),
      dark,
    );
    // Opening
    final opening = Path()
      ..moveTo(left + aw * 0.3, base.dy)
      ..lineTo(left + aw * 0.3, top + height * 0.52)
      ..arcToPoint(
        Offset(left + aw * 0.7, top + height * 0.52),
        radius: Radius.circular(aw * 0.2),
      )
      ..lineTo(left + aw * 0.7, base.dy)
      ..close();
    canvas.drawPath(opening, Paint()..color = const Color(0xFFDCE8FB));
  }

  @override
  bool shouldRepaint(covariant _CityPainter old) =>
      old.showTrain != showTrain || old.showMonument != showMonument;
}

/// Side view of a metro train, drawn into [r].
void _drawTrain(Canvas canvas, Rect r) {
  final body = Paint()..color = Colors.white;
  final outline = Paint()
    ..color = const Color(0xFF9AA6BD)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.2;
  final stripe = Paint()..color = const Color(0xFFD32F4A);
  final blueStripe = Paint()..color = const Color(0xFF1546B3);
  final window = Paint()..color = const Color(0xFF2B3B5C);

  const cars = 3;
  final gap = r.width * 0.012;
  final carW = (r.width - gap * (cars - 1)) / cars;
  for (var i = 0; i < cars; i++) {
    final left = r.left + i * (carW + gap);
    final isFront = i == cars - 1;
    final path = Path();
    final rr = RRect.fromRectAndCorners(
      Rect.fromLTWH(left, r.top, carW, r.height),
      topLeft: const Radius.circular(4),
      bottomLeft: const Radius.circular(3),
      topRight: Radius.circular(isFront ? r.height * 0.45 : 4),
      bottomRight: const Radius.circular(3),
    );
    path.addRRect(rr);
    canvas.drawPath(path, body);
    canvas.drawPath(path, outline);

    // Windows
    final winTop = r.top + r.height * 0.18;
    final winH = r.height * 0.32;
    final n = 5;
    final usable = carW * (isFront ? 0.78 : 0.92);
    final ww = usable / n * 0.7;
    for (var k = 0; k < n; k++) {
      final wx = left + carW * 0.05 + k * usable / n;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(wx, winTop, ww, winH),
          const Radius.circular(2),
        ),
        window,
      );
    }
    // Stripes
    canvas.drawRect(
      Rect.fromLTWH(
        left + 1,
        r.top + r.height * 0.6,
        carW * (isFront ? 0.92 : 1) - 2,
        r.height * 0.08,
      ),
      stripe,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        left + 1,
        r.top + r.height * 0.7,
        carW * (isFront ? 0.92 : 1) - 2,
        r.height * 0.05,
      ),
      blueStripe,
    );
  }
}

/// Standalone train illustration used on the Route Search screen.
class TrainIllustration extends StatelessWidget {
  final double height;
  const TrainIllustration({super.key, this.height = 140});

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    width: double.infinity,
    child: CustomPaint(painter: _TrainScenePainter()),
  );
}

class _TrainScenePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final far = Paint()..color = const Color(0xFFD5E2F7);
    final rnd = math.Random(11);
    double x = 0;
    while (x < w) {
      final bw = 12 + rnd.nextDouble() * 20;
      final bh = h * (0.15 + rnd.nextDouble() * 0.35);
      canvas.drawRect(Rect.fromLTWH(x, h * 0.75 - bh, bw, bh), far);
      x += bw + 3;
    }
    canvas.drawRect(
      Rect.fromLTWH(0, h * 0.75, w, h * 0.25),
      Paint()..color = const Color(0xFFE3EAF6),
    );
    canvas.drawRect(
      Rect.fromLTWH(0, h * 0.75, w, 4),
      Paint()..color = const Color(0xFF8D9AB3),
    );
    _drawTrain(canvas, Rect.fromLTWH(w * 0.08, h * 0.42, w * 0.84, h * 0.33));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
