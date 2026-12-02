import 'dart:math' as math;
import 'dart:ui' show PathMetric;
import 'package:flutter/material.dart';

class _Sec {
  final String organ;
  final Path path;
  late final PathMetric metric = path.computeMetrics().first;
  late final double len = metric.length;
  _Sec(this.organ, this.path);
}

/// هندسة الرسم التشريحي في فضاء وحدات 100 × 150.
class G {
  static const double w = 100;
  static const double h = 150;

  static Path _poly(List<Offset> p) {
    final path = Path()..moveTo(p.first.dx, p.first.dy);
    for (final o in p.skip(1)) {
      path.lineTo(o.dx, o.dy);
    }
    return path;
  }

  static Path _smooth(List<Offset> p) {
    final path = Path()..moveTo(p[0].dx, p[0].dy);
    for (int i = 1; i < p.length - 1; i++) {
      final mid = Offset((p[i].dx + p[i + 1].dx) / 2, (p[i].dy + p[i + 1].dy) / 2);
      path.quadraticBezierTo(p[i].dx, p[i].dy, mid.dx, mid.dy);
    }
    path.lineTo(p.last.dx, p.last.dy);
    return path;
  }

  // ---------- الأشكال ----------
  static final Path mouthRoute = _poly(const [Offset(50, 19), Offset(50, 23)]);

  static final Path mouthPath = Path()
    ..addOval(Rect.fromCenter(center: const Offset(50, 19.5), width: 11, height: 5));

  static final Path esophagusPath =
      _poly(const [Offset(50, 23), Offset(50, 46), Offset(53, 52)]);

  static final Path stomachRoute = _smooth(const [
    Offset(53, 52),
    Offset(62, 60),
    Offset(60, 70),
    Offset(52, 76),
  ]);

  static final Path stomachPath = Path()
    ..moveTo(52, 50)
    ..cubicTo(68, 48, 77, 62, 71, 73)
    ..cubicTo(65, 84, 50, 78, 46, 68)
    ..cubicTo(43, 60, 46, 54, 52, 50)
    ..close();

  static final Path liverPath = Path()
    ..moveTo(16, 54)
    ..cubicTo(30, 48, 46, 50, 52, 56)
    ..cubicTo(50, 66, 36, 70, 24, 66)
    ..cubicTo(16, 62, 13, 58, 16, 54)
    ..close();

  static final Path gallPath = Path()
    ..addOval(Rect.fromCenter(center: const Offset(41, 67.5), width: 5.5, height: 9));

  static final Path pancreasPath = Path()
    ..moveTo(38, 84)
    ..cubicTo(48, 78, 64, 78, 78, 82)
    ..cubicTo(74, 89, 56, 90, 38, 92)
    ..close();

  static final Path smallPath = _smooth(const [
    Offset(52, 76),
    Offset(50, 92),
    Offset(50, 100),
    Offset(36, 102),
    Offset(64, 104),
    Offset(66, 110),
    Offset(34, 112),
    Offset(36, 117),
    Offset(64, 119),
    Offset(58, 123),
    Offset(40, 122),
    Offset(30, 117),
  ]);

  static final Path largePath = _poly(const [
    Offset(26, 115),
    Offset(26, 95),
    Offset(74, 95),
    Offset(74, 117),
    Offset(66, 123),
    Offset(56, 119),
    Offset(50, 125),
  ]);

  static final Path rectumPath =
      _poly(const [Offset(50, 125), Offset(50, 131), Offset(50, 139)]);

  static final Path bodyPath = Path()
    ..addOval(Rect.fromCenter(center: const Offset(50, 14), width: 24, height: 26))
    ..addRect(const Rect.fromLTRB(44, 24, 56, 36))
    ..addRRect(RRect.fromLTRBR(8, 34, 92, 146, const Radius.circular(22)));

  static const Map<String, Offset> anchors = {
    'mouth': Offset(50, 19.5),
    'esophagus': Offset(50, 38),
    'stomach': Offset(62, 62),
    'small': Offset(50, 101),
    'large': Offset(26, 105),
    'rectum': Offset(50, 132),
    'liver': Offset(28, 58),
    'pancreas': Offset(58, 85),
    'gallbladder': Offset(41, 67.5),
  };

  // ---------- مسار الطعام ----------
  static final List<_Sec> _secs = [
    _Sec('mouth', mouthRoute),
    _Sec('esophagus', esophagusPath),
    _Sec('stomach', stomachRoute),
    _Sec('small', smallPath),
    _Sec('large', largePath),
    _Sec('rectum', rectumPath),
  ];

  static final double _total = _secs.fold(0.0, (a, s) => a + s.len);

  static Offset posAt(double t) {
    var d = t.clamp(0.0, 1.0) * _total;
    for (final s in _secs) {
      if (d <= s.len) return s.metric.getTangentForOffset(d)!.position;
      d -= s.len;
    }
    final l = _secs.last;
    return l.metric.getTangentForOffset(l.len)!.position;
  }

  static String organAt(double t) {
    var d = t.clamp(0.0, 1.0) * _total;
    for (final s in _secs) {
      if (d <= s.len) return s.organ;
      d -= s.len;
    }
    return _secs.last.organ;
  }

  /// منتصف مقطع العضو على مسار الطعام (أو null للأعضاء المساعدة).
  static double? tMid(String id) {
    double acc = 0;
    double? start;
    double end = 0;
    for (final s in _secs) {
      if (s.organ == id) {
        start ??= acc;
        end = acc + s.len;
      }
      acc += s.len;
    }
    if (start == null) return null;
    return ((start + end) / 2) / _total;
  }

  static Color foodColor(String organ) {
    switch (organ) {
      case 'mouth':
      case 'esophagus':
        return const Color(0xFFE9953B);
      case 'stomach':
        return const Color(0xFFC98A45);
      case 'small':
        return const Color(0xFFF0D07A);
      default:
        return const Color(0xFF8A5A2B);
    }
  }

  // ---------- اختبار اللمس ----------
  static List<Offset> _sample(Path p) {
    final out = <Offset>[];
    for (final m in p.computeMetrics()) {
      for (double d = 0; d <= m.length; d += 1.5) {
        out.add(m.getTangentForOffset(d)!.position);
      }
      out.add(m.getTangentForOffset(m.length)!.position);
    }
    return out;
  }

  static final Map<String, List<Offset>> _samples = {
    'esophagus': _sample(esophagusPath),
    'small': _sample(smallPath),
    'large': _sample(largePath),
    'rectum': _sample(rectumPath),
  };

  static bool _near(String id, Offset p, double r) {
    for (final q in _samples[id]!) {
      if ((q - p).distance <= r) return true;
    }
    return false;
  }

  static String? hit(Offset p) {
    final gx = (p.dx - 41) / 3.8;
    final gy = (p.dy - 67.5) / 5.8;
    if (gx * gx + gy * gy <= 1) return 'gallbladder';
    if (_near('small', p, 4.0)) return 'small';
    if (_near('rectum', p, 4.5)) return 'rectum';
    if (_near('large', p, 5.0)) return 'large';
    final mx = (p.dx - 50) / 7.5;
    final my = (p.dy - 19.5) / 4.8;
    if (mx * mx + my * my <= 1) return 'mouth';
    if (_near('esophagus', p, 4.2)) return 'esophagus';
    if (stomachPath.contains(p)) return 'stomach';
    if (pancreasPath.contains(p)) return 'pancreas';
    if (liverPath.contains(p)) return 'liver';
    return null;
  }
}

class DigestivePainter extends CustomPainter {
  final String? selected;
  final String? focus;
  final double? foodT;
  final double pulse;
  final bool silhouette;
  final bool hints;
  final Offset? zoomAt;
  final double zoom;

  DigestivePainter({
    this.selected,
    this.focus,
    this.foodT,
    this.pulse = 0,
    this.silhouette = true,
    this.hints = false,
    this.zoomAt,
    this.zoom = 1,
  });

  static const _gold = Color(0xFFFFD166);

  double _a(String id) => (focus == null || focus == id) ? 1.0 : 0.25;

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width / G.w, size.height / G.h);
    final off = Offset((size.width - G.w * s) / 2, (size.height - G.h * s) / 2);
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    if (zoom > 1 && zoomAt != null) {
      canvas.translate(size.width / 2, size.height / 2);
      canvas.scale(zoom);
      canvas.translate(-(off.dx + s * zoomAt!.dx), -(off.dy + s * zoomAt!.dy));
    }
    canvas.translate(off.dx, off.dy);
    canvas.scale(s);

    if (silhouette) _body(canvas);

    _fill(canvas, 'liver', G.liverPath, const Color(0xFF8E3B2E), const Color(0xFFBF6049));
    _fill(canvas, 'pancreas', G.pancreasPath, const Color(0xFFD9A24E), const Color(0xFFF4D899));
    _fill(canvas, 'gallbladder', G.gallPath, const Color(0xFF4F8A3A), const Color(0xFF93C873));
    _fill(canvas, 'stomach', G.stomachPath, const Color(0xFFD9707A), const Color(0xFFF5B8AE));
    _tube(canvas, 'esophagus', G.esophagusPath, 5, const Color(0xFFD77A7A), const Color(0xFFF2AAA8));
    _tube(canvas, 'large', G.largePath, 7, const Color(0xFFC9695C), const Color(0xFFE9A08E));
    _tube(canvas, 'small', G.smallPath, 4.6, const Color(0xFFEE9A8D), const Color(0xFFFAC9BD));
    _tube(canvas, 'rectum', G.rectumPath, 6, const Color(0xFFB85A50), const Color(0xFFDC8E80));
    _fill(canvas, 'mouth', G.mouthPath, const Color(0xFFB83A48), const Color(0xFFEA7780));
    final ta = _a('mouth');
    canvas.drawLine(
      const Offset(45.5, 19.5),
      const Offset(54.5, 19.5),
      Paint()
        ..color = Colors.white.withValues(alpha: ta)
        ..strokeWidth = 1.1
        ..strokeCap = StrokeCap.round,
    );
    // فتحة الشرج
    canvas.drawCircle(
      const Offset(50, 139),
      3.2,
      Paint()..color = const Color(0xFF9E463E).withValues(alpha: _a('rectum')),
    );

    if (hints && selected == null) _hints(canvas);
    if (foodT != null) _food(canvas);
    canvas.restore();
  }

  void _body(Canvas c) {
    final a = focus != null ? 0.4 : 1.0;
    final r = G.bodyPath.getBounds();
    c.drawPath(
      G.bodyPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFFF8E6D8).withValues(alpha: a),
            const Color(0xFFEBCBB8).withValues(alpha: a),
          ],
        ).createShader(r),
    );
    c.drawPath(
      G.bodyPath,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8
        ..color = const Color(0xFFCFA48E).withValues(alpha: a),
    );
    final eye = Paint()..color = const Color(0xFF6B4A3E).withValues(alpha: a);
    c.drawCircle(const Offset(45.5, 10.5), 1.1, eye);
    c.drawCircle(const Offset(54.5, 10.5), 1.1, eye);
  }

  void _selGlow(Canvas c, String id, Path p, double sw) {
    if (selected != id) return;
    final col = _gold.withValues(alpha: 0.6 + 0.3 * pulse);
    final blur = MaskFilter.blur(BlurStyle.normal, 2.5 + 2 * pulse);
    if (sw > 0) {
      c.drawPath(
        p,
        Paint()
          ..color = col
          ..maskFilter = blur
          ..style = PaintingStyle.stroke
          ..strokeWidth = sw + 4 + 2 * pulse
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    } else {
      c.drawPath(p, Paint()..color = col..maskFilter = blur);
      c.drawPath(
        p,
        Paint()
          ..color = col
          ..maskFilter = blur
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3 + 2 * pulse,
      );
    }
  }

  void _fill(Canvas c, String id, Path path, Color dark, Color light) {
    final a = _a(id);
    _selGlow(c, id, path, 0);
    final r = path.getBounds();
    c.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [light.withValues(alpha: a), dark.withValues(alpha: a)],
        ).createShader(r),
    );
    c.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.7
        ..color = Color.lerp(dark, Colors.black, 0.3)!.withValues(alpha: a),
    );
    c.save();
    c.clipPath(path);
    c.drawOval(
      Rect.fromLTWH(r.left + r.width * 0.12, r.top + r.height * 0.1, r.width * 0.4, r.height * 0.25),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.25 * a)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
    );
    c.restore();
  }

  void _tube(Canvas c, String id, Path path, double width, Color dark, Color light) {
    final a = _a(id);
    _selGlow(c, id, path, width);
    Paint stroke(double w, Color col) => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = col;
    c.drawPath(path, stroke(width + 1.2, Color.lerp(dark, Colors.black, 0.3)!.withValues(alpha: a)));
    c.drawPath(path, stroke(width, dark.withValues(alpha: a)));
    c.save();
    c.translate(-width * 0.12, -width * 0.12);
    c.drawPath(path, stroke(width * 0.35, light.withValues(alpha: 0.8 * a)));
    c.restore();
  }

  void _hints(Canvas c) {
    for (final e in G.anchors.entries) {
      c.drawCircle(
        e.value,
        1.5 + 0.9 * pulse,
        Paint()..color = Colors.white.withValues(alpha: 0.92),
      );
      c.drawCircle(
        e.value,
        1.5 + 0.9 * pulse,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.7
          ..color = const Color(0xFF0B6E6E),
      );
    }
  }

  void _food(Canvas c) {
    final t = foodT!;
    for (int i = 4; i >= 0; i--) {
      final tt = (t - i * 0.012).clamp(0.0, 1.0);
      final p = G.posAt(tt);
      final col = G.foodColor(G.organAt(tt));
      c.drawCircle(
        p,
        3.0 - i * 0.5,
        Paint()..color = col.withValues(alpha: 1 - i * 0.2),
      );
    }
    final head = G.posAt(t);
    c.drawCircle(
      head + const Offset(-0.8, -0.8),
      0.9,
      Paint()..color = Colors.white.withValues(alpha: 0.7),
    );
  }

  @override
  bool shouldRepaint(covariant DigestivePainter old) => true;
}
