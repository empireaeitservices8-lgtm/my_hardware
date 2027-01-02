import 'dart:math' as math;

import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/hardware_logo_badge.dart';
import '../view_model/splash_viewmodel.dart';

/// Premium animated Splash screen for the MY HARDWARE application.
class SplashView extends StatefulWidget {
  final WidgetBuilder nextScreenBuilder;

  const SplashView({
    super.key,
    required this.nextScreenBuilder,
  });

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> with TickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final AnimationController _ambientController;

  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _titleFade;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _dividerWidth;
  late final Animation<double> _taglineFade;
  late final Animation<Offset> _taglineSlide;
  late final Animation<double> _progressFade;

  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1350),
    );

    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat(reverse: true);

    _logoFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
    );
    _logoScale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOutBack),
      ),
    );

    _titleFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.32, 0.70, curve: Curves.easeOut),
    );
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.35),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.32, 0.72, curve: Curves.easeOutCubic),
      ),
    );

    _dividerWidth = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.48, 0.80, curve: Curves.easeOutCubic),
    );

    _taglineFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.55, 0.90, curve: Curves.easeOut),
    );
    _taglineSlide = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.55, 0.92, curve: Curves.easeOutCubic),
      ),
    );

    _progressFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.65, 1.0, curve: Curves.easeOut),
    );

    _entranceController.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<SplashViewModel>().startSplash();
    });
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _ambientController.dispose();
    super.dispose();
  }

  void _navigateToNext() {
    if (_hasNavigated || !mounted) return;
    _hasNavigated = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder<void>(
          pageBuilder: (context, _, _) => widget.nextScreenBuilder(context),
          transitionsBuilder: (_, animation, _, child) {
            return FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: Curves.easeInOut,
              ),
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.98, end: 1.0).animate(
                  CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  ),
                ),
                child: child,
              ),
            );
          },
          transitionDuration: const Duration(milliseconds: 420),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<SplashViewModel>();
    if (viewModel.isCompleted) {
      _navigateToNext();
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final height = constraints.maxHeight;
          final shortestSide = math.min(width, height);

          final topCircleSize = width * 1.12;
          final bottomCircleSize = width * 0.96;
          final logoSize = (shortestSide * 0.33).clamp(112.0, 148.0);
          final titleFontSize = (shortestSide * 0.068).clamp(22.0, 30.0);
          final taglineFontSize = (shortestSide * 0.031).clamp(11.0, 14.0);
          final progressWidth = (shortestSide * 0.26).clamp(88.0, 120.0);
          final bottomPadding = MediaQuery.paddingOf(context).bottom +
              (height * 0.10).clamp(52.0, 92.0);

          return AnimatedBuilder(
            animation: _ambientController,
            builder: (context, child) {
              final pulse = _ambientController.value;
              return Stack(
                children: [
                  // Top-right soft breathing circular accent
                  Positioned(
                    top: -topCircleSize * 0.48 + (pulse * 10),
                    right: -topCircleSize * 0.44 - (pulse * 8),
                    child: Container(
                      width: topCircleSize,
                      height: topCircleSize,
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          colors: [
                            AppColors.secondary.withValues(alpha: 0.22),
                            AppColors.lightAccent.withValues(alpha: 0.85),
                          ],
                        ),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),

                  // Bottom-left soft breathing circular accent
                  Positioned(
                    bottom: -bottomCircleSize * 0.48 - (pulse * 10),
                    left: -bottomCircleSize * 0.48 + (pulse * 8),
                    child: Container(
                      width: bottomCircleSize,
                      height: bottomCircleSize,
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          colors: [
                            AppColors.lightAccent,
                            AppColors.lightAccent.withValues(alpha: 0.45),
                          ],
                        ),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),

                  // Soft center glow behind logo
                  Center(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: height * 0.12),
                      child: Container(
                        width: logoSize * (1.75 + pulse * 0.14),
                        height: logoSize * (1.75 + pulse * 0.14),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              AppColors.secondary.withValues(
                                alpha: 0.16 + pulse * 0.08,
                              ),
                              AppColors.background.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  child!,
                ],
              );
            },
            child: Stack(
              children: [
                // Centered brand mark, title, divider, and tagline
                Center(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: 24,
                      right: 24,
                      bottom: height * 0.06,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FadeTransition(
                          opacity: _logoFade,
                          child: ScaleTransition(
                            scale: _logoScale,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.circular(logoSize * 0.28),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primary
                                        .withValues(alpha: 0.18),
                                    blurRadius: 28,
                                    offset: const Offset(0, 14),
                                  ),
                                ],
                              ),
                              child: HardwareLogoBadge(size: logoSize),
                            ),
                          ),
                        ),
                        SizedBox(height: (height * 0.028).clamp(18.0, 28.0)),
                        FadeTransition(
                          opacity: _titleFade,
                          child: SlideTransition(
                            position: _titleSlide,
                            child: Text(
                              'MY HARDWARE',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                fontSize: titleFontSize,
                                fontWeight: FontWeight.w800,
                                color: AppColors.primary,
                                letterSpacing: 1.4,
                                height: 1.2,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        AnimatedBuilder(
                          animation: _dividerWidth,
                          builder: (context, _) {
                            return Container(
                              width: 56 * _dividerWidth.value,
                              height: 2.5,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    AppColors.primary,
                                    AppColors.secondary,
                                    AppColors.primary,
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 10),
                        FadeTransition(
                          opacity: _taglineFade,
                          child: SlideTransition(
                            position: _taglineSlide,
                            child: Text(
                              'QUALITY THAT LASTS.',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                fontSize: taglineFontSize,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                                letterSpacing: 1.8,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Bottom sleek animated copper progress indicator
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: bottomPadding,
                  child: FadeTransition(
                    opacity: _progressFade,
                    child: Center(
                      child: Container(
                        width: progressWidth,
                        height: 4.5,
                        decoration: BoxDecoration(
                          color: AppColors.border,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: FractionallySizedBox(
                            widthFactor: viewModel.progress.clamp(0.05, 1.0),
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    AppColors.primary,
                                    AppColors.secondary,
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(4),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.secondary
                                        .withValues(alpha: 0.55),
                                    blurRadius: 8,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
