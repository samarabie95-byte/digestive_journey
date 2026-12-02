import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme.dart';
import 'digestive_painter.dart';

/// شعار التطبيق: أيقونة الجهاز الهضمي على خلفية متدرجة.
class AppLogo extends StatefulWidget {
  final double size;
  final bool animate;
  const AppLogo({super.key, this.size = 120, this.animate = true});

  @override
  State<AppLogo> createState() => _AppLogoState();
}

class _AppLogoState extends State<AppLogo> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  );

  @override
  void initState() {
    super.initState();
    if (widget.animate) _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, widget.animate ? -6 * math.sin(_c.value * 2 * math.pi) : 0),
        child: child,
      ),
      child: Semantics(
        label: 'شعار رحلة داخل جسم الإنسان',
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(size * 0.27),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF15A89E), AppColors.tealDark],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.teal.withValues(alpha: 0.4),
                blurRadius: size * 0.16,
                offset: Offset(0, size * 0.07),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: size * 0.78,
                height: size * 0.78,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.13),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(size * 0.1),
                child: CustomPaint(
                  size: Size.infinite,
                  painter: DigestivePainter(silhouette: false),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
