import 'dart:math' as math;

import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/product_card.dart';
import '../../../models/order_model.dart';
import '../../main_shell/view_model/main_shell_viewmodel.dart';
import 'order_tracking_view.dart';

/// Animated order confirmation screen shown after placing an order from Checkout.
class OrderSuccessView extends StatefulWidget {
  final String orderId;
  final String customerFirstName;
  final int itemCount;
  final String paymentLabel;
  final String arrivingDate;
  final int totalAmount;
  final VoidCallback? onTrackOrder;

  const OrderSuccessView({
    super.key,
    required this.orderId,
    required this.customerFirstName,
    required this.itemCount,
    required this.paymentLabel,
    this.arrivingDate = 'Sat, 2 Jan',
    required this.totalAmount,
    this.onTrackOrder,
  });

  @override
  State<OrderSuccessView> createState() => _OrderSuccessViewState();
}

class _OrderSuccessViewState extends State<OrderSuccessView>
    with TickerProviderStateMixin {
  late final AnimationController _mainController;
  late final AnimationController _pulseController;

  late final Animation<double> _badgeScale;
  late final Animation<double> _checkDraw;
  late final Animation<double> _confettiBurst;
  late final Animation<double> _titleFade;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _cardFade;
  late final Animation<Offset> _cardSlide;
  late final Animation<double> _buttonsFade;
  late final Animation<Offset> _buttonsSlide;

  @override
  void initState() {
    super.initState();

    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1250),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();

    _badgeScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.45, curve: Curves.easeOutBack),
      ),
    );

    _checkDraw = CurvedAnimation(
      parent: _mainController,
      curve: const Interval(0.28, 0.62, curve: Curves.easeInOutCubic),
    );

    _confettiBurst = CurvedAnimation(
      parent: _mainController,
      curve: const Interval(0.22, 0.75, curve: Curves.easeOutCubic),
    );

    _titleFade = CurvedAnimation(
      parent: _mainController,
      curve: const Interval(0.42, 0.72, curve: Curves.easeOut),
    );
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.42, 0.75, curve: Curves.easeOutCubic),
      ),
    );

    _cardFade = CurvedAnimation(
      parent: _mainController,
      curve: const Interval(0.55, 0.85, curve: Curves.easeOut),
    );
    _cardSlide = Tween<Offset>(
      begin: const Offset(0, 0.18),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.55, 0.88, curve: Curves.easeOutCubic),
      ),
    );

    _buttonsFade = CurvedAnimation(
      parent: _mainController,
      curve: const Interval(0.68, 1.0, curve: Curves.easeOut),
    );
    _buttonsSlide = Tween<Offset>(
      begin: const Offset(0, 0.22),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.68, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _mainController.forward();
  }

  @override
  void dispose() {
    _mainController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final horizontalPadding = (width * 0.065).clamp(20.0, 28.0);

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 20,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 40,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),

                    // Animated success checkmark badge with pulsing ring & confetti burst
                    Column(
                      children: [
                        SizedBox(
                          width: 230,
                          height: 196,
                          child: AnimatedBuilder(
                            animation: Listenable.merge([
                              _mainController,
                              _pulseController,
                            ]),
                            builder: (context, _) {
                              final pulse = _pulseController.value;
                              return Stack(
                                alignment: Alignment.center,
                                children: [
                                  // Expanding celebration pulse ring
                                  Opacity(
                                    opacity: (1.0 - pulse).clamp(0.0, 1.0) *
                                        0.38 *
                                        _badgeScale.value.clamp(0.0, 1.0),
                                    child: Transform.scale(
                                      scale: 0.92 + (pulse * 0.55),
                                      child: Container(
                                        width: 148,
                                        height: 148,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: AppColors.success,
                                            width: 2.5,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  // Bursting celebratory confetti particles
                                  CustomPaint(
                                    size: const Size(230, 196),
                                    painter: _ConfettiBurstPainter(
                                      progress: _confettiBurst.value,
                                      floatPhase: pulse * 2 * math.pi,
                                    ),
                                  ),

                                  // Outer warm cream halo + green checkmark circle
                                  ScaleTransition(
                                    scale: _badgeScale,
                                    child: Container(
                                      width: 152,
                                      height: 152,
                                      decoration: BoxDecoration(
                                        color: AppColors.lightAccent,
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.success
                                                .withValues(alpha: 0.16),
                                            blurRadius: 24,
                                            offset: const Offset(0, 10),
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Container(
                                          width: 104,
                                          height: 104,
                                          decoration: const BoxDecoration(
                                            color: AppColors.success,
                                            shape: BoxShape.circle,
                                          ),
                                          child: CustomPaint(
                                            painter: _AnimatedCheckPainter(
                                              progress: _checkDraw.value,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 14),

                        FadeTransition(
                          opacity: _titleFade,
                          child: SlideTransition(
                            position: _titleSlide,
                            child: Column(
                              children: [
                                Text(
                                  'Order placed!',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.poppins(
                                    fontSize: 26,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.primary,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "Thank you, ${widget.customerFirstName}. We're packing your order.",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.poppins(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 26),

                        // Order details summary card
                        FadeTransition(
                          opacity: _cardFade,
                          child: SlideTransition(
                            position: _cardSlide,
                            child: Container(
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: AppColors.card,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: AppColors.border,
                                  width: 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primary
                                        .withValues(alpha: 0.05),
                                    blurRadius: 16,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  _OrderDetailRow(
                                    label: 'Order ID',
                                    value: widget.orderId,
                                  ),
                                  const SizedBox(height: 10),
                                  _OrderDetailRow(
                                    label: 'Items',
                                    value: '${widget.itemCount}',
                                  ),
                                  const SizedBox(height: 10),
                                  _OrderDetailRow(
                                    label: 'Payment',
                                    value: widget.paymentLabel,
                                  ),
                                  const SizedBox(height: 10),
                                  _OrderDetailRow(
                                    label: 'Arriving',
                                    value: widget.arrivingDate,
                                  ),
                                  const Divider(
                                    height: 24,
                                    color: AppColors.border,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Total paid',
                                        style: GoogleFonts.poppins(
                                          fontSize: 14.5,
                                          fontWeight: FontWeight.w800,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                      Text(
                                        formatInrPrice(widget.totalAmount),
                                        style: GoogleFonts.poppins(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w800,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Action buttons
                    FadeTransition(
                      opacity: _buttonsFade,
                      child: SlideTransition(
                        position: _buttonsSlide,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 28),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              SizedBox(
                                height: 54,
                                child: ElevatedButton(
                                  onPressed: widget.onTrackOrder ??
                                      () {
                                        Navigator.of(context).pushReplacement(
                                          MaterialPageRoute<void>(
                                            builder: (_) => OrderTrackingView(
                                              order: OrderItem(
                                                orderId: widget.orderId,
                                                itemTitle: 'Impact Drill 13mm',
                                                dateAndPayment:
                                                    '28 Dec 2026, ${widget.paymentLabel}',
                                                totalAmount: widget.totalAmount,
                                                status: OrderStatus.shipped,
                                                illustrationType: 'drill',
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.secondary,
                                    foregroundColor: AppColors.textPrimary,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    textStyle: GoogleFonts.poppins(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  child: const Text('Track Order'),
                                ),
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                height: 54,
                                child: OutlinedButton(
                                  onPressed: () {
                                    context
                                        .read<MainShellViewModel>()
                                        .resetToHome();
                                    Navigator.of(context)
                                        .popUntil((route) => route.isFirst);
                                  },
                                  style: OutlinedButton.styleFrom(
                                    backgroundColor: AppColors.card,
                                    foregroundColor: AppColors.primary,
                                    side: const BorderSide(
                                      color: AppColors.primary,
                                      width: 1.2,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    textStyle: GoogleFonts.poppins(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  child: const Text('Continue Shopping'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _AnimatedCheckPainter extends CustomPainter {
  const _AnimatedCheckPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;

    final paint = Paint()
      ..color = AppColors.card
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width * 0.27, size.height * 0.52)
      ..lineTo(size.width * 0.44, size.height * 0.68)
      ..lineTo(size.width * 0.74, size.height * 0.35);

    for (final metric in path.computeMetrics()) {
      final extract = metric.extractPath(0, metric.length * progress);
      canvas.drawPath(extract, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _AnimatedCheckPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _ConfettiBurstPainter extends CustomPainter {
  const _ConfettiBurstPainter({
    required this.progress,
    required this.floatPhase,
  });

  final double progress;
  final double floatPhase;

  static const _particles = [
    (angle: -2.55, distance: 92.0, radius: 5.5, color: AppColors.secondary),
    (angle: -1.95, distance: 86.0, radius: 4.0, color: AppColors.primary),
    (angle: -0.58, distance: 94.0, radius: 5.5, color: AppColors.secondary),
    (angle: -0.12, distance: 88.0, radius: 4.0, color: AppColors.success),
    (angle: 0.62, distance: 92.0, radius: 5.0, color: AppColors.secondary),
    (angle: 1.25, distance: 86.0, radius: 3.8, color: AppColors.primary),
    (angle: 2.38, distance: 94.0, radius: 5.5, color: AppColors.secondary),
    (angle: 2.95, distance: 86.0, radius: 4.0, color: AppColors.success),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;

    final center = Offset(size.width / 2, size.height / 2);

    for (int i = 0; i < _particles.length; i++) {
      final p = _particles[i];
      final bob = math.sin(floatPhase + i) * 3.0;
      final dist = p.distance * progress;
      final offset = Offset(
        center.dx + math.cos(p.angle) * dist,
        center.dy + math.sin(p.angle) * dist + bob,
      );

      final paint = Paint()
        ..color = p.color.withValues(alpha: progress.clamp(0.0, 1.0))
        ..style = PaintingStyle.fill;

      canvas.drawCircle(offset, p.radius * progress, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiBurstPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.floatPhase != floatPhase;
}

class _OrderDetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _OrderDetailRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13.5,
            fontWeight: FontWeight.w400,
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
