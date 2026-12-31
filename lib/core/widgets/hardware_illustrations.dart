import 'dart:math' as math;

import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

/// Supported vector hardware illustration types shared across screens.
enum HardwareIllustrationType {
  drill,
  paintBucket,
  faucet,
  hardHat,
  plumbing,
  electrical,
  buildingMaterials,
  kitchen,
}

/// Renders a crisp custom-painted hardware illustration for the given [type].
class HardwareIllustration extends StatelessWidget {
  final HardwareIllustrationType type;

  const HardwareIllustration({
    super.key,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _HardwareIllustrationPainter(type: type),
      child: const SizedBox.expand(),
    );
  }
}

class _HardwareIllustrationPainter extends CustomPainter {
  final HardwareIllustrationType type;

  _HardwareIllustrationPainter({required this.type});

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    final ox = (size.width - s) / 2;
    final oy = (size.height - s) / 2;

    switch (type) {
      case HardwareIllustrationType.drill:
        _paintDrill(canvas, ox, oy, s);
      case HardwareIllustrationType.paintBucket:
        _paintBucket(canvas, ox, oy, s);
      case HardwareIllustrationType.faucet:
        _paintFaucet(canvas, ox, oy, s);
      case HardwareIllustrationType.hardHat:
        _paintHardHat(canvas, ox, oy, s);
      case HardwareIllustrationType.plumbing:
        _paintPlumbingPipe(canvas, ox, oy, s);
      case HardwareIllustrationType.electrical:
        _paintLightbulb(canvas, ox, oy, s);
      case HardwareIllustrationType.buildingMaterials:
        _paintBricks(canvas, ox, oy, s);
      case HardwareIllustrationType.kitchen:
        _paintKitchenSink(canvas, ox, oy, s);
    }
  }

  void _paintDrill(Canvas canvas, double ox, double oy, double s) {
    final primaryPaint = Paint()..color = AppColors.primary;
    final copperPaint = Paint()..color = AppColors.secondary;
    final darkPaint = Paint()..color = AppColors.textPrimary;
    final mutedPaint = Paint()..color = AppColors.textSecondary;

    final handlePath = Path()
      ..moveTo(ox + s * 0.34, oy + s * 0.44)
      ..lineTo(ox + s * 0.50, oy + s * 0.44)
      ..lineTo(ox + s * 0.40, oy + s * 0.80)
      ..lineTo(ox + s * 0.24, oy + s * 0.80)
      ..close();
    canvas.drawPath(handlePath, copperPaint);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.16, oy + s * 0.77, s * 0.34, s * 0.17),
        Radius.circular(s * 0.04),
      ),
      darkPaint,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.16, oy + s * 0.20, s * 0.52, s * 0.28),
        Radius.circular(s * 0.13),
      ),
      primaryPaint,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.66, oy + s * 0.26, s * 0.13, s * 0.16),
        Radius.circular(s * 0.03),
      ),
      mutedPaint,
    );

    canvas.drawRect(
      Rect.fromLTWH(ox + s * 0.79, oy + s * 0.31, s * 0.18, s * 0.06),
      darkPaint,
    );
  }

  void _paintBucket(Canvas canvas, double ox, double oy, double s) {
    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(ox + s * 0.24, oy + s * 0.32, s * 0.52, s * 0.56),
      Radius.circular(s * 0.08),
    );

    canvas.drawArc(
      Rect.fromLTWH(ox + s * 0.26, oy + s * 0.08, s * 0.48, s * 0.42),
      math.pi,
      math.pi,
      false,
      Paint()
        ..color = AppColors.textSecondary
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.032,
    );

    canvas.drawRRect(bodyRect, Paint()..color = AppColors.card);
    canvas.drawRRect(
      bodyRect,
      Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.02,
    );

    canvas.drawRect(
      Rect.fromLTWH(ox + s * 0.245, oy + s * 0.48, s * 0.51, s * 0.24),
      Paint()..color = AppColors.secondary,
    );

    final textPainter = TextPainter(
      text: TextSpan(
        text: 'MH',
        style: GoogleFonts.poppins(
          fontSize: s * 0.14,
          fontWeight: FontWeight.w800,
          color: AppColors.primary,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    textPainter.paint(
      canvas,
      Offset(
        ox + s * 0.50 - textPainter.width / 2,
        oy + s * 0.60 - textPainter.height / 2,
      ),
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.20, oy + s * 0.29, s * 0.60, s * 0.10),
        Radius.circular(s * 0.045),
      ),
      Paint()..color = AppColors.primary,
    );
  }

  void _paintFaucet(Canvas canvas, double ox, double oy, double s) {
    final primaryStroke = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.14
      ..strokeCap = StrokeCap.round;

    final pipePath = Path()
      ..moveTo(ox + s * 0.28, oy + s * 0.80)
      ..lineTo(ox + s * 0.28, oy + s * 0.42)
      ..arcToPoint(
        Offset(ox + s * 0.66, oy + s * 0.42),
        radius: Radius.circular(s * 0.19),
        clockwise: true,
      )
      ..lineTo(ox + s * 0.66, oy + s * 0.54);
    canvas.drawPath(pipePath, primaryStroke);

    final copperPaint = Paint()..color = AppColors.secondary;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.14, oy + s * 0.80, s * 0.28, s * 0.08),
        Radius.circular(s * 0.04),
      ),
      copperPaint,
    );

    canvas.drawRect(
      Rect.fromLTWH(ox + s * 0.24, oy + s * 0.16, s * 0.08, s * 0.14),
      copperPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.13, oy + s * 0.12, s * 0.30, s * 0.08),
        Radius.circular(s * 0.04),
      ),
      copperPaint,
    );

    final dropPath = Path()
      ..moveTo(ox + s * 0.66, oy + s * 0.67)
      ..quadraticBezierTo(
        ox + s * 0.76,
        oy + s * 0.80,
        ox + s * 0.66,
        oy + s * 0.88,
      )
      ..quadraticBezierTo(
        ox + s * 0.56,
        oy + s * 0.80,
        ox + s * 0.66,
        oy + s * 0.67,
      )
      ..close();
    canvas.drawPath(dropPath, copperPaint);
  }

  void _paintHardHat(Canvas canvas, double ox, double oy, double s) {
    final domeRect = Rect.fromLTWH(
      ox + s * 0.16,
      oy + s * 0.24,
      s * 0.68,
      s * 0.96,
    );
    canvas.drawArc(
      domeRect,
      math.pi,
      math.pi,
      true,
      Paint()..color = AppColors.secondary,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.44, oy + s * 0.22, s * 0.12, s * 0.38),
        Radius.circular(s * 0.05),
      ),
      Paint()..color = AppColors.primary,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.08, oy + s * 0.68, s * 0.84, s * 0.13),
        Radius.circular(s * 0.065),
      ),
      Paint()..color = AppColors.primary,
    );
  }

  void _paintPlumbingPipe(Canvas canvas, double ox, double oy, double s) {
    final pipePaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.18
      ..strokeCap = StrokeCap.butt;

    final path = Path()
      ..moveTo(ox + s * 0.18, oy + s * 0.28)
      ..lineTo(ox + s * 0.54, oy + s * 0.28)
      ..arcToPoint(
        Offset(ox + s * 0.68, oy + s * 0.42),
        radius: Radius.circular(s * 0.14),
        clockwise: true,
      )
      ..lineTo(ox + s * 0.68, oy + s * 0.82);
    canvas.drawPath(path, pipePaint);

    final flangePaint = Paint()..color = AppColors.secondary;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.13, oy + s * 0.16, s * 0.08, s * 0.24),
        Radius.circular(s * 0.03),
      ),
      flangePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.56, oy + s * 0.78, s * 0.24, s * 0.08),
        Radius.circular(s * 0.03),
      ),
      flangePaint,
    );
  }

  void _paintLightbulb(Canvas canvas, double ox, double oy, double s) {
    final bulbPaint = Paint()..color = AppColors.secondary;
    canvas.drawCircle(
      Offset(ox + s * 0.50, oy + s * 0.42),
      s * 0.24,
      bulbPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.37, oy + s * 0.56, s * 0.26, s * 0.16),
        Radius.circular(s * 0.04),
      ),
      bulbPaint,
    );

    final filamentPaint = Paint()
      ..color = AppColors.card
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.03
      ..strokeCap = StrokeCap.round;
    final filament = Path()
      ..moveTo(ox + s * 0.44, oy + s * 0.56)
      ..lineTo(ox + s * 0.42, oy + s * 0.38)
      ..lineTo(ox + s * 0.50, oy + s * 0.44)
      ..lineTo(ox + s * 0.58, oy + s * 0.38)
      ..lineTo(ox + s * 0.56, oy + s * 0.56);
    canvas.drawPath(filament, filamentPaint);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.39, oy + s * 0.72, s * 0.22, s * 0.12),
        Radius.circular(s * 0.04),
      ),
      Paint()..color = AppColors.primary,
    );
  }

  void _paintBricks(Canvas canvas, double ox, double oy, double s) {
    final primaryPaint = Paint()..color = AppColors.primary;
    final copperPaint = Paint()..color = AppColors.secondary;
    final radius = Radius.circular(s * 0.025);

    // Row 1
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.16, oy + s * 0.24, s * 0.30, s * 0.14),
        radius,
      ),
      primaryPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.50, oy + s * 0.24, s * 0.30, s * 0.14),
        radius,
      ),
      copperPaint,
    );

    // Row 2
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.24, oy + s * 0.42, s * 0.30, s * 0.14),
        radius,
      ),
      copperPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.58, oy + s * 0.42, s * 0.30, s * 0.14),
        radius,
      ),
      primaryPaint,
    );

    // Row 3
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.16, oy + s * 0.60, s * 0.30, s * 0.14),
        radius,
      ),
      primaryPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + s * 0.50, oy + s * 0.60, s * 0.30, s * 0.14),
        radius,
      ),
      copperPaint,
    );
  }

  void _paintKitchenSink(Canvas canvas, double ox, double oy, double s) {
    final tapPaint = Paint()
      ..color = AppColors.secondary
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.08
      ..strokeCap = StrokeCap.round;

    final tapPath = Path()
      ..moveTo(ox + s * 0.50, oy + s * 0.48)
      ..lineTo(ox + s * 0.50, oy + s * 0.26)
      ..arcToPoint(
        Offset(ox + s * 0.68, oy + s * 0.26),
        radius: Radius.circular(s * 0.09),
        clockwise: true,
      )
      ..lineTo(ox + s * 0.68, oy + s * 0.34);
    canvas.drawPath(tapPath, tapPaint);

    final basinRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(ox + s * 0.16, oy + s * 0.48, s * 0.68, s * 0.34),
      Radius.circular(s * 0.12),
    );
    canvas.drawRRect(
      basinRect,
      Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.03,
    );

    canvas.drawCircle(
      Offset(ox + s * 0.50, oy + s * 0.65),
      s * 0.045,
      Paint()..color = AppColors.textSecondary,
    );
  }

  @override
  bool shouldRepaint(covariant _HardwareIllustrationPainter oldDelegate) =>
      oldDelegate.type != type;
}
