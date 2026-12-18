import 'package:flutter/rendering.dart';

/// Draws the app icon: a white metro train front with a stripe in the
/// Delhi Metro line colours, on tracks, over the brand-blue gradient.
///
/// Used by `tool/generate_icons_test.dart` to render the launcher icons,
/// and by [AppIconPainter] wherever the logo is shown in the app.
class AppIconArt {
  AppIconArt._();

  static const bgTop = Color(0xFF2A63E0);
  static const bgBottom = Color(0xFF0B2E80);
  static const glass = Color(0xFF16336F);
  static const lineColours = [
    Color(0xFFE53935), // red
    Color(0xFFFFC107), // yellow
    Color(0xFF1E63D6), // blue
    Color(0xFF2E9E4F), // green
    Color(0xFF8E44AD), // violet
  ];

  /// Paints the gradient background over [rect]. [radius] rounds the corners
  /// (0 for full-bleed adaptive-icon backgrounds).
  static void paintBackground(Canvas c, Rect rect, {double radius = 0}) {
    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [bgTop, bgBottom],
      ).createShader(rect);
    c.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)), paint);
  }

  /// Paints the train and tracks centred in [rect]. Everything is sized
  /// relative to [rect], so pass a smaller rect to keep inside a safe zone.
  static void paintTrain(Canvas c, Rect rect) {
    final s = rect.width;
    Offset p(double x, double y) => rect.topLeft + Offset(x * s, y * s);
    Rect r(double l, double t, double w, double h) =>
        Rect.fromLTWH(rect.left + l * s, rect.top + t * s, w * s, h * s);

    final white = Paint()..color = const Color(0xFFFFFFFF);

    // Tracks: two rails converging towards the train, plus sleepers.
    final rail = Paint()
      ..color = const Color(0xCCFFFFFF)
      ..strokeWidth = s * 0.028
      ..strokeCap = StrokeCap.round;
    c.drawLine(p(0.40, 0.80), p(0.24, 0.95), rail);
    c.drawLine(p(0.60, 0.80), p(0.76, 0.95), rail);
    final sleeper = Paint()
      ..color = const Color(0x80FFFFFF)
      ..strokeWidth = s * 0.022
      ..strokeCap = StrokeCap.round;
    for (final (y, half) in const [(0.845, 0.17), (0.905, 0.225)]) {
      c.drawLine(p(0.5 - half, y), p(0.5 + half, y), sleeper);
    }

    // Body: rounded at the top like a metro cab.
    final body = RRect.fromRectAndCorners(
      r(0.25, 0.14, 0.50, 0.62),
      topLeft: Radius.circular(s * 0.16),
      topRight: Radius.circular(s * 0.16),
      bottomLeft: Radius.circular(s * 0.07),
      bottomRight: Radius.circular(s * 0.07),
    );
    c.drawRRect(body, white);

    // Destination board.
    c.drawRRect(
      RRect.fromRectAndRadius(
        r(0.39, 0.195, 0.22, 0.045),
        Radius.circular(s * 0.02),
      ),
      Paint()..color = glass,
    );

    // Windscreen.
    c.drawRRect(
      RRect.fromRectAndCorners(
        r(0.31, 0.27, 0.38, 0.20),
        topLeft: Radius.circular(s * 0.09),
        topRight: Radius.circular(s * 0.09),
        bottomLeft: Radius.circular(s * 0.03),
        bottomRight: Radius.circular(s * 0.03),
      ),
      Paint()..color = glass,
    );
    // Glare on the windscreen.
    final glare = Path()
      ..moveTo(p(0.36, 0.45).dx, p(0.36, 0.45).dy)
      ..lineTo(p(0.47, 0.29).dx, p(0.47, 0.29).dy)
      ..lineTo(p(0.53, 0.29).dx, p(0.53, 0.29).dy)
      ..lineTo(p(0.42, 0.45).dx, p(0.42, 0.45).dy)
      ..close();
    c.drawPath(glare, Paint()..color = const Color(0x33FFFFFF));

    // Stripe in the metro line colours.
    final stripe = r(0.25, 0.515, 0.50, 0.055);
    final seg = stripe.width / lineColours.length;
    for (var i = 0; i < lineColours.length; i++) {
      c.drawRect(
        Rect.fromLTWH(
          stripe.left + i * seg,
          stripe.top,
          seg + 0.5,
          stripe.height,
        ),
        Paint()..color = lineColours[i],
      );
    }

    // Headlights.
    final lamp = Paint()..color = const Color(0xFFFFC107);
    final lampRing = Paint()..color = glass;
    for (final x in const [0.335, 0.665]) {
      c.drawCircle(p(x, 0.655), s * 0.042, lampRing);
      c.drawCircle(p(x, 0.655), s * 0.027, lamp);
    }

    // Coupler / bumper.
    c.drawRRect(
      RRect.fromRectAndRadius(
        r(0.44, 0.63, 0.12, 0.05),
        Radius.circular(s * 0.015),
      ),
      lampRing,
    );

    // Bogies under the cab.
    for (final x in const [0.30, 0.62]) {
      c.drawRRect(
        RRect.fromRectAndRadius(
          r(x, 0.755, 0.08, 0.045),
          Radius.circular(s * 0.015),
        ),
        white,
      );
    }
  }
}

/// The full rounded-square icon, for use as the in-app logo.
class AppIconPainter extends CustomPainter {
  const AppIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    AppIconArt.paintBackground(canvas, rect, radius: size.width * 0.22);
    AppIconArt.paintTrain(canvas, rect);
  }

  @override
  bool shouldRepaint(covariant AppIconPainter oldDelegate) => false;
}
