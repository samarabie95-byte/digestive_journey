import 'package:flutter/material.dart';
import '../data/organs.dart';
import '../theme.dart';
import 'digestive_diagram.dart';

/// صورة العضو: تعرض الصورة الواقعية من assets/images/<id>.jpg إن وُجدت،
/// وإلا تعرض رسمًا تشريحيًا مقرّبًا للعضو.
class OrganImage extends StatelessWidget {
  final Organ organ;
  final double height;
  final double? foodT;

  const OrganImage({
    super.key,
    required this.organ,
    this.height = 200,
    this.foodT,
  });

  Widget _fallback() {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          colors: [Color(0xFF1B8A8A), AppColors.tealDark],
          radius: 0.9,
        ),
      ),
      child: ZoomedOrgan(
        organId: organ.id,
        at: organ.zoomAt,
        zoom: organ.zoom,
        foodT: foodT,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'صورة ${organ.name}',
      image: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'assets/images/${organ.id}.jpg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) => _fallback(),
              ),
              Positioned(
                bottom: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    organ.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
