import 'package:flutter/material.dart';
import 'digestive_painter.dart';

/// رسم تشريحي تفاعلي للجهاز الهضمي: اضغط على أي عضو لاختياره.
class DigestiveDiagram extends StatefulWidget {
  final String? selected;
  final String? focus;
  final double? foodT;
  final bool hints;
  final bool silhouette;
  final ValueChanged<String>? onTap;

  const DigestiveDiagram({
    super.key,
    this.selected,
    this.focus,
    this.foodT,
    this.hints = false,
    this.silhouette = true,
    this.onTap,
  });

  @override
  State<DigestiveDiagram> createState() => _DigestiveDiagramState();
}

class _DigestiveDiagramState extends State<DigestiveDiagram>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: G.w / G.h,
      child: LayoutBuilder(
        builder: (context, cs) {
          final s = cs.maxWidth / G.w;
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: widget.onTap == null
                ? null
                : (d) {
                    final id = G.hit(d.localPosition / s);
                    if (id != null) widget.onTap!(id);
                  },
            child: AnimatedBuilder(
              animation: _c,
              builder: (context, _) => CustomPaint(
                size: Size(cs.maxWidth, cs.maxHeight),
                painter: DigestivePainter(
                  selected: widget.selected,
                  focus: widget.focus,
                  foodT: widget.foodT,
                  hints: widget.hints,
                  silhouette: widget.silhouette,
                  pulse: Curves.easeInOut.transform(_c.value),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// عرض مقرّب لعضو واحد (يظهر بدل الصورة إن لم توضع صورة حقيقية).
class ZoomedOrgan extends StatefulWidget {
  final String organId;
  final Offset at;
  final double zoom;
  final double? foodT;
  const ZoomedOrgan({
    super.key,
    required this.organId,
    required this.at,
    required this.zoom,
    this.foodT,
  });

  @override
  State<ZoomedOrgan> createState() => _ZoomedOrganState();
}

class _ZoomedOrganState extends State<ZoomedOrgan>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) => CustomPaint(
        size: Size.infinite,
        painter: DigestivePainter(
          focus: widget.organId,
          selected: widget.organId,
          zoomAt: widget.at,
          zoom: widget.zoom,
          foodT: widget.foodT,
          pulse: Curves.easeInOut.transform(_c.value),
        ),
      ),
    );
  }
}
