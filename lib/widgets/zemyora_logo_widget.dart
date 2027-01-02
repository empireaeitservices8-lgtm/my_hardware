import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../utils/colors.dart';

/// Custom-painted golden botanical "Z" monogram with metallic gold gradient,
/// overlapping calligraphic rings, and filled golden leaves.
class ZemyoraLogoWidget extends StatelessWidget {
  const ZemyoraLogoWidget({
    super.key,
    this.size = 96,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _ZemyoraMonogramPainter(),
      ),
    );
  }
}

class _ZemyoraMonogramPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * 0.43;

    final rect = Rect.fromCircle(center: center, radius: radius * 1.15);
    const goldGradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        AppColors.goldLight,
        AppColors.gold,
        AppColors.goldDark,
        AppColors.goldLight,
      ],
      stops: [0.0, 0.38, 0.72, 1.0],
    );

    final ringPaint = Paint()
      ..shader = goldGradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.022
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final subtleRingPaint = Paint()
      ..shader = goldGradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.013
      ..isAntiAlias = true;

    // Outer overlapping calligraphic rings
    canvas.drawCircle(center, radius, ringPaint);
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(-0.22);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset.zero,
        width: radius * 1.88,
        height: radius * 2.04,
      ),
      subtleRingPaint,
    );
    canvas.restore();

    // Calligraphic botanical "Z" monogram
    final zPaint = Paint()
      ..shader = goldGradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.055
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final zPath = Path()
      ..moveTo(center.dx - radius * 0.44, center.dy - radius * 0.36)
      ..quadraticBezierTo(
        center.dx,
        center.dy - radius * 0.46,
        center.dx + radius * 0.44,
        center.dy - radius * 0.36,
      )
      ..lineTo(center.dx - radius * 0.42, center.dy + radius * 0.36)
      ..quadraticBezierTo(
        center.dx,
        center.dy + radius * 0.46,
        center.dx + radius * 0.44,
        center.dy + radius * 0.36,
      );

    canvas.drawPath(zPath, zPaint);

    // Filled golden botanical leaves at top-right and bottom-left of ring
    final leafPaint = Paint()
      ..shader = goldGradient.createShader(rect)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    _drawLeaf(
      canvas,
      origin: Offset(center.dx + radius * 0.54, center.dy - radius * 0.58),
      length: radius * 0.34,
      width: radius * 0.14,
      angle: -0.75,
      paint: leafPaint,
    );
    _drawLeaf(
      canvas,
      origin: Offset(center.dx + radius * 0.72, center.dy - radius * 0.32),
      length: radius * 0.28,
      width: radius * 0.11,
      angle: -0.15,
      paint: leafPaint,
    );
    _drawLeaf(
      canvas,
      origin: Offset(center.dx - radius * 0.56, center.dy + radius * 0.56),
      length: radius * 0.34,
      width: radius * 0.14,
      angle: 2.38,
      paint: leafPaint,
    );
    _drawLeaf(
      canvas,
      origin: Offset(center.dx - radius * 0.73, center.dy + radius * 0.30),
      length: radius * 0.26,
      width: radius * 0.10,
      angle: 2.95,
      paint: leafPaint,
    );
  }

  void _drawLeaf(
    Canvas canvas, {
    required Offset origin,
    required double length,
    required double width,
    required double angle,
    required Paint paint,
  }) {
    canvas.save();
    canvas.translate(origin.dx, origin.dy);
    canvas.rotate(angle);
    final path = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(length * 0.5, -width, length, 0)
      ..quadraticBezierTo(length * 0.5, width, 0, 0)
      ..close();
    canvas.drawPath(path, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Complete brand lockup: golden "Z" emblem + serif `ZEMYORA` +
/// `AYURVEDA WELLNESS RETREAT` + gold lotus divider + `HEAL • BALANCE • TRANSFORM`
/// + optional role badge label.
class ZemyoraBrandLockupWidget extends StatelessWidget {
  const ZemyoraBrandLockupWidget({
    super.key,
    this.logoSize = 92,
    this.roleLabel,
    this.showTagline = true,
  });

  final double logoSize;
  final String? roleLabel;
  final bool showTagline;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ZemyoraLogoWidget(size: logoSize),
        const SizedBox(height: 14),
        const Text(
          'ZEMYORA',
          style: TextStyle(
            fontFamily: 'Georgia',
            fontSize: 28,
            fontWeight: FontWeight.w500,
            letterSpacing: 5.5,
            color: AppColors.primaryDark,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'AYURVEDA WELLNESS RETREAT',
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            letterSpacing: 2.8,
            color: AppColors.goldDark,
          ),
        ),
        const SizedBox(height: 12),
        const _GoldLotusDivider(),
        if (showTagline) ...[
          const SizedBox(height: 10),
          const Text(
            'HEAL • BALANCE • TRANSFORM',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              letterSpacing: 2.2,
              color: AppColors.textMuted,
            ),
          ),
        ],
        if (roleLabel != null && roleLabel!.trim().isNotEmpty) ...[
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.sageWashLight,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.gold.withValues(alpha: 0.45),
              ),
            ),
            child: Text(
              roleLabel!.trim().toUpperCase(),
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.6,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _GoldLotusDivider extends StatelessWidget {
  const _GoldLotusDivider();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 170,
      height: 18,
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.gold.withValues(alpha: 0.0),
                    AppColors.gold,
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: CustomPaint(
              size: const Size(22, 14),
              painter: _LotusIconPainter(),
            ),
          ),
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.gold,
                    AppColors.gold.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LotusIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.gold
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final cx = size.width / 2;
    final baseY = size.height * 0.92;

    // Center petal
    final centerPetal = Path()
      ..moveTo(cx, baseY)
      ..quadraticBezierTo(cx - 4.5, size.height * 0.45, cx, 0)
      ..quadraticBezierTo(cx + 4.5, size.height * 0.45, cx, baseY)
      ..close();

    // Left petal
    final leftPetal = Path()
      ..moveTo(cx - 1.5, baseY)
      ..quadraticBezierTo(cx - 9, size.height * 0.65, 1, size.height * 0.32)
      ..quadraticBezierTo(cx - 3, size.height * 0.38, cx - 1.5, baseY)
      ..close();

    // Right petal
    final rightPetal = Path()
      ..moveTo(cx + 1.5, baseY)
      ..quadraticBezierTo(
        cx + 9,
        size.height * 0.65,
        size.width - 1,
        size.height * 0.32,
      )
      ..quadraticBezierTo(cx + 3, size.height * 0.38, cx + 1.5, baseY)
      ..close();

    canvas.drawPath(centerPetal, paint);
    canvas.drawPath(leftPetal, paint);
    canvas.drawPath(rightPetal, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
