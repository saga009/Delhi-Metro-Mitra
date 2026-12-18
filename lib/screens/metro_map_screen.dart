import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/metro_data.dart';
import '../l10n/strings.dart';
import '../models/metro_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'station_info_screen.dart';

class MetroMapScreen extends StatefulWidget {
  final bool embedded;
  const MetroMapScreen({super.key, this.embedded = false});

  @override
  State<MetroMapScreen> createState() => _MetroMapScreenState();
}

/// How the map should frame itself when (re)fitted.
enum _Frame { city, network }

class _MetroMapScreenState extends State<MetroMapScreen>
    with SingleTickerProviderStateMixin {
  final _controller = TransformationController();
  late final _anim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 350),
  );
  Animation<Matrix4>? _tween;

  // Canvas height follows the network's real aspect ratio.
  late final _projector = _Projector(1400);
  late final Size _canvas = _projector.size;
  String? _selected;

  /// The map lives in an IndexedStack, so its first layout can be 0×0; we
  /// frame it once it has a real size (and on rotation) unless the user
  /// already moved it.
  Size? _fittedFor;
  Size _viewport = Size.zero;
  bool _userMoved = false;
  _Frame? _pendingFrame;

  /// Width of the area shown when the map opens, in km. ~10 km makes station
  /// names readable on a phone while still showing central Delhi.
  static const _cityViewKm = 10.0;
  static const _cityCentre = 'Rajiv Chowk';
  static const _maxScale = 6.0;

  @override
  void initState() {
    super.initState();
    _anim.addListener(() {
      if (_tween != null) _controller.value = _tween!.value;
    });
  }

  @override
  void dispose() {
    _anim.dispose();
    _controller.dispose();
    super.dispose();
  }

  double get _fitScale => math.min(
    _viewport.width / _canvas.width,
    _viewport.height / _canvas.height,
  );

  Matrix4 _matrixFor(Offset canvasPoint, double scale) {
    final dx = _viewport.width / 2 - canvasPoint.dx * scale;
    final dy = _viewport.height / 2 - canvasPoint.dy * scale;
    return Matrix4.identity()
      ..translateByDouble(dx, dy, 0, 1)
      ..scaleByDouble(scale, scale, 1, 1);
  }

  Matrix4 _frameMatrix(_Frame f) {
    if (f == _Frame.network) {
      return _matrixFor(
        Offset(_canvas.width / 2, _canvas.height / 2),
        _fitScale,
      );
    }
    final s = (_viewport.width / (_cityViewKm * _projector.pxPerKm)).clamp(
      _fitScale,
      _maxScale,
    );
    return _matrixFor(_projector.project(MetroData.stations[_cityCentre]!), s);
  }

  void _animateTo(Matrix4 target) {
    _tween = Matrix4Tween(
      begin: _controller.value.clone(),
      end: target,
    ).animate(CurvedAnimation(parent: _anim, curve: Curves.easeOutCubic));
    _anim.forward(from: 0);
  }

  void _zoom(double factor) {
    final m = _controller.value.clone();
    final current = m.getMaxScaleOnAxis();
    final target = (current * factor).clamp(0.15, _maxScale);
    final f = target / current;
    _userMoved = true;
    final centre = Offset(_viewport.width / 2, _viewport.height / 2);
    // Scale about the viewport centre: the pivot is in screen space, so it
    // has to be applied *before* (left of) the current transform.
    final pivot = Matrix4.identity()
      ..translateByDouble(centre.dx, centre.dy, 0, 1)
      ..scaleByDouble(f, f, 1, 1)
      ..translateByDouble(-centre.dx, -centre.dy, 0, 1);
    _animateTo(pivot..multiply(m));
  }

  Future<void> _findStation() async {
    final s = await pickStation(context, title: tr('Find on map'));
    if (s == null || !mounted) return;
    _userMoved = true;
    setState(() => _selected = s);
    final scale = math.max(_controller.value.getMaxScaleOnAxis(), 2.0);
    _animateTo(_matrixFor(_projector.project(MetroData.stations[s]!), scale));
  }

  void _onTap(Offset p) {
    String? best;
    var bestD = double.infinity;
    final scale = _controller.value.getMaxScaleOnAxis();
    for (final s in MetroData.stations.values) {
      final d = (_projector.project(s) - p).distance;
      if (d < bestD) {
        bestD = d;
        best = s.name;
      }
    }
    // ~28 on-screen pixels, whatever the zoom level.
    if (best == null || bestD > 28 / scale) {
      setState(() => _selected = null);
      return;
    }
    setState(() => _selected = best);
    _showStationSheet(MetroData.stations[best]!);
  }

  void _showStationSheet(Station st) {
    final gates = stationGates[st.name];
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StationText(st.name, fontSize: 22, fontWeight: FontWeight.w800),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                for (final l in {for (final l in st.lines) l.name: l}.values)
                  LineChip(line: l),
              ],
            ),
            if (gates != null) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(
                    Icons.door_sliding_rounded,
                    size: 18,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    tr('{n} gates at this station', {'n': gates.length}),
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => StationInfoScreen(station: st.name),
                  ),
                );
              },
              child: Text(tr('View Station Info')),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final body = Column(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, c) {
              final vp = Size(c.maxWidth, c.maxHeight);
              _viewport = vp;
              final hasSize = vp.width > 0 && vp.height > 0;
              if (hasSize &&
                  (_pendingFrame != null ||
                      (_fittedFor != vp && !_userMoved))) {
                final frame = _pendingFrame ?? _Frame.city;
                final animate = _pendingFrame != null && _fittedFor != null;
                _pendingFrame = null;
                _fittedFor = vp;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (!mounted) return;
                  animate
                      ? _animateTo(_frameMatrix(frame))
                      : _controller.value = _frameMatrix(frame);
                });
              }
              return Stack(
                children: [
                  Container(
                    color: const Color(0xFFF7F9FC),
                    child: InteractiveViewer(
                      transformationController: _controller,
                      constrained: false,
                      minScale: 0.15,
                      maxScale: _maxScale,
                      boundaryMargin: const EdgeInsets.all(600),
                      onInteractionStart: (_) {
                        _userMoved = true;
                        _anim.stop();
                      },
                      child: GestureDetector(
                        onTapUp: (d) => _onTap(d.localPosition),
                        child: CustomPaint(
                          size: _canvas,
                          painter: _MapPainter(
                            _projector,
                            _selected,
                            _controller,
                            () => _viewport,
                            AppState.instance.isHindi,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 12,
                    bottom: 16,
                    child: Column(
                      children: [
                        _ZoomButton(
                          icon: Icons.add_rounded,
                          tooltip: tr('Zoom in'),
                          onTap: () => _zoom(1.5),
                        ),
                        const SizedBox(height: 10),
                        _ZoomButton(
                          icon: Icons.remove_rounded,
                          tooltip: tr('Zoom out'),
                          onTap: () => _zoom(1 / 1.5),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        Container(
          color: Colors.white,
          height: 46,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              for (final l in MetroData.displayLines)
                Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: Row(
                    children: [
                      Container(
                        width: 18,
                        height: 6,
                        decoration: BoxDecoration(
                          color: l.color,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        tr(l.name),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );

    return Scaffold(
      appBar: SubPageAppBar(
        title: tr('Metro Map'),
        showBack: !widget.embedded,
        showHome: !widget.embedded,
        actions: [
          IconButton(
            tooltip: tr('Find on map'),
            icon: const Icon(Icons.search_rounded),
            onPressed: _findStation,
          ),
          IconButton(
            tooltip: tr('Central Delhi'),
            icon: const Icon(Icons.center_focus_strong_rounded),
            onPressed: () => setState(() {
              _userMoved = false;
              _pendingFrame = _Frame.city;
            }),
          ),
          IconButton(
            tooltip: tr('Whole network'),
            icon: const Icon(Icons.zoom_out_map_rounded),
            onPressed: () => setState(() {
              _userMoved = true;
              _pendingFrame = _Frame.network;
            }),
          ),
        ],
      ),
      body: body,
    );
  }
}

class _ZoomButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  const _ZoomButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Tooltip(
    message: tooltip,
    child: Material(
      color: Colors.white,
      shape: const CircleBorder(side: BorderSide(color: AppColors.border)),
      elevation: 3,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(11),
          child: Icon(icon, size: 26),
        ),
      ),
    ),
  );
}

/// Projects station lat/lng onto the map canvas.
class _Projector {
  late final Size size;
  late final double minLat, maxLat, minLng, maxLng, scale;
  static const pad = 120.0;
  static final _kx = math.cos(28.6 * math.pi / 180);

  _Projector(double width) {
    final st = MetroData.stations.values;
    minLat = st.map((s) => s.lat).reduce(math.min);
    maxLat = st.map((s) => s.lat).reduce(math.max);
    minLng = st.map((s) => s.lng).reduce(math.min);
    maxLng = st.map((s) => s.lng).reduce(math.max);
    scale = (width - pad * 2) / ((maxLng - minLng) * _kx);
    size = Size(width, (maxLat - minLat) * scale + pad * 2);
  }

  /// Canvas pixels per kilometre (1° latitude ≈ 111 km).
  double get pxPerKm => scale / 111.0;

  Offset project(Station s) => Offset(
    pad + (s.lng - minLng) * _kx * scale,
    pad + (maxLat - s.lat) * scale,
  );
}

class _MapPainter extends CustomPainter {
  final _Projector p;
  final String? selected;
  final TransformationController controller;
  final Size Function() viewport;
  final bool hindi;
  _MapPainter(this.p, this.selected, this.controller, this.viewport, this.hindi)
    : super(repaint: controller);

  /// Laid-out labels, reused across frames (layout is the expensive part).
  static final Map<String, TextPainter> _labelCache = {};

  static final Set<String> _terminals = {
    for (final l in MetroData.lines) ...[l.startTerminal, l.endTerminal],
  };

  @override
  void paint(Canvas canvas, Size size) {
    // Current zoom: dots, lines and labels keep a readable on-screen size.
    final z = controller.value.getMaxScaleOnAxis();
    double px(double screenPx) => screenPx / z;

    // Visible part of the canvas, so off-screen labels are skipped.
    final inv = Matrix4.inverted(controller.value);
    final vp = viewport();
    final tl = MatrixUtils.transformPoint(inv, Offset.zero);
    final br = MatrixUtils.transformPoint(inv, Offset(vp.width, vp.height));
    final visible = Rect.fromPoints(tl, br).inflate(px(120));

    // Lines
    for (final line in MetroData.lines) {
      final path = Path();
      for (var i = 0; i < line.stations.length; i++) {
        final o = p.project(MetroData.stations[line.stations[i]]!);
        i == 0 ? path.moveTo(o.dx, o.dy) : path.lineTo(o.dx, o.dy);
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = line.color
          ..strokeWidth = px(5).clamp(3.0, 16.0)
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }

    // Station dots
    final dots = <String, (Offset, double)>{};
    for (final s in MetroData.stations.values) {
      final o = p.project(s);
      final big = s.isInterchange;
      final isSel = s.name == selected;
      final r = big || isSel
          ? px(6.5).clamp(5.0, 18.0)
          : px(3.8).clamp(2.5, 9.0);
      dots[s.name] = (o, r);
      canvas.drawCircle(o, r, Paint()..color = Colors.white);
      canvas.drawCircle(
        o,
        r,
        Paint()
          ..color = isSel
              ? AppColors.primary
              : (big ? AppColors.text : s.lines.first.color)
          ..style = PaintingStyle.stroke
          ..strokeWidth = (big || isSel ? px(2.2) : px(1.6)).clamp(1.0, 6.0),
      );
    }

    // Labels: most important first; a label is skipped when it would overlap
    // one already placed, so the map never turns into a pile of text.
    final ordered = MetroData.stations.values.toList()
      ..sort((a, b) => _priority(b).compareTo(_priority(a)));
    final placed = <Rect>[];
    for (final s in ordered) {
      final (o, r) = dots[s.name]!;
      if (!visible.contains(o)) continue;
      final pr = _priority(s);
      // Zoomed far out: only interchanges/terminals; closer in: everything.
      if (pr < 2 && z < 0.9) continue;
      if (pr >= 2 && pr < 3 && z < 0.28) continue;
      final tp = _labelPainter(s.name, major: pr >= 2);
      final w = px(tp.width), h = px(tp.height);
      final gap = r + px(4);
      final candidates = [
        Rect.fromLTWH(o.dx + gap, o.dy - h / 2, w, h), // right
        Rect.fromLTWH(o.dx - gap - w, o.dy - h / 2, w, h), // left
        Rect.fromLTWH(o.dx - w / 2, o.dy - gap - h, w, h), // above
        Rect.fromLTWH(o.dx - w / 2, o.dy + gap, w, h), // below
      ];
      Rect? spot;
      for (final c in candidates) {
        if (!placed.any((q) => q.overlaps(c))) {
          spot = c;
          break;
        }
      }
      if (spot == null && pr < 4) continue;
      spot ??= candidates.first; // always label the selected station
      placed.add(spot);
      canvas.drawRRect(
        RRect.fromRectAndRadius(spot.inflate(px(2)), Radius.circular(px(4))),
        Paint()..color = Colors.white.withValues(alpha: 0.85),
      );
      canvas.save();
      canvas.translate(spot.left, spot.top);
      canvas.scale(1 / z);
      tp.paint(canvas, Offset.zero);
      canvas.restore();
    }
  }

  /// 4 selected, 3 interchange, 2 terminal, 1 other.
  int _priority(Station s) => s.name == selected
      ? 4
      : s.isInterchange
      ? 3
      : _terminals.contains(s.name)
      ? 2
      : 1;

  /// Two-line label: app language on top, the other language below.
  TextPainter _labelPainter(String name, {required bool major}) {
    final key = '$hindi|$major|$name';
    return _labelCache.putIfAbsent(key, () {
      final en = name;
      final hi = stationHi(name);
      final first = hindi ? hi : en;
      final second = hindi ? en : hi;
      return TextPainter(
        textDirection: TextDirection.ltr,
        text: TextSpan(
          children: [
            TextSpan(
              text: first,
              style: TextStyle(
                fontSize: major ? 13.5 : 12,
                height: 1.15,
                color: AppColors.text,
                fontWeight: major ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
            if (second != first)
              TextSpan(
                text: '\n$second',
                style: TextStyle(
                  fontSize: major ? 12 : 10.5,
                  height: 1.2,
                  color: const Color(0xFF4A5568),
                  fontWeight: FontWeight.w500,
                ),
              ),
          ],
        ),
      )..layout();
    });
  }

  @override
  bool shouldRepaint(covariant _MapPainter old) =>
      old.selected != selected ||
      old.controller != controller ||
      old.hindi != hindi;
}
