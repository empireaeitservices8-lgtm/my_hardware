import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

/// Reusable Espresso Brown (or inverted white) squircle logo badge.
class HardwareLogoBadge extends StatelessWidget {
  final double size;
  final bool inverted;

  const HardwareLogoBadge({
    super.key,
    required this.size,
    this.inverted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: ShapeDecoration(
        color: inverted ? AppColors.card : AppColors.primary,
        shape: ContinuousRectangleBorder(
          borderRadius: BorderRadius.circular(size * 0.58),
        ),
      ),
      child: CustomPaint(
        painter: _HardwareLogoPainter(inverted: inverted),
      ),
    );
  }
}

class _HardwareLogoPainter extends CustomPainter {
  final bool inverted;

  _HardwareLogoPainter({required this.inverted});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final unit = size.width;

    // 1. Copper Hammer (bottom-left to top-right, rotated +45 degrees)
    canvas.save();
    canvas.translate(cx, cy);
    canvas.rotate(math.pi / 4);

    final hammerPaint = Paint()
      ..color = AppColors.secondary
      ..style = PaintingStyle.fill;

    final handleRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(0, unit * 0.04),
        width: unit * 0.115,
        height: unit * 0.54,
      ),
      Radius.circular(unit * 0.058),
    );
    canvas.drawRRect(handleRect, hammerPaint);

    final headRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(0, -unit * 0.195),
        width: unit * 0.31,
        height: unit * 0.14,
      ),
      Radius.circular(unit * 0.048),
    );
    canvas.drawRRect(headRect, hammerPaint);
    canvas.restore();

    // 2. Wrench (top-left to bottom-right, rotated -45 degrees)
    canvas.save();
    canvas.translate(cx, cy);
    canvas.rotate(-math.pi / 4);

    final wrenchPaint = Paint()
      ..color = inverted ? AppColors.primary : AppColors.card
      ..style = PaintingStyle.fill;

    final wrenchHandle = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(0, unit * 0.08),
        width: unit * 0.115,
        height: unit * 0.46,
      ),
      Radius.circular(unit * 0.058),
    );
    canvas.drawRRect(wrenchHandle, wrenchPaint);

    final jawCenter = Offset(0, -unit * 0.195);
    final jawRadius = unit * 0.145;
    final outerJaw = Path()
      ..addOval(Rect.fromCircle(center: jawCenter, radius: jawRadius));
    final innerCutout = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(0, -unit * 0.255),
            width: unit * 0.115,
            height: unit * 0.19,
          ),
          Radius.circular(unit * 0.025),
        ),
      );
    final jawPath = Path.combine(
      PathOperation.difference,
      outerJaw,
      innerCutout,
    );
    canvas.drawPath(jawPath, wrenchPaint);

    final pivotPaint = Paint()
      ..color = inverted ? AppColors.card : AppColors.primary
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset.zero, unit * 0.034, pivotPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _HardwareLogoPainter oldDelegate) =>
      oldDelegate.inverted != inverted;
}
