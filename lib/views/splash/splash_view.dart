import 'dart:math' as math;

import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/hardware_logo_badge.dart';
import '../../viewmodels/splash_viewmodel.dart';

/// Splash screen for the MY HARDWARE application.
class SplashView extends StatefulWidget {
  final WidgetBuilder nextScreenBuilder;

  const SplashView({
    super.key,
    required this.nextScreenBuilder,
  });

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOut,
    );
    _scaleAnimation = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: Curves.easeOutCubic,
      ),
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
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 300),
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
          final progressWidth = (shortestSide * 0.21).clamp(72.0, 96.0);
          final bottomPadding = MediaQuery.paddingOf(context).bottom +
              (height * 0.11).clamp(56.0, 96.0);

          return Stack(
            children: [
              // Top-right soft circular accent
              Positioned(
                top: -topCircleSize * 0.48,
                right: -topCircleSize * 0.44,
                child: Container(
                  width: topCircleSize,
                  height: topCircleSize,
                  decoration: const BoxDecoration(
                    color: AppColors.lightAccent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              // Bottom-left soft circular accent
              Positioned(
                bottom: -bottomCircleSize * 0.48,
                left: -bottomCircleSize * 0.48,
                child: Container(
                  width: bottomCircleSize,
                  height: bottomCircleSize,
                  decoration: const BoxDecoration(
                    color: AppColors.lightAccent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              // Centered brand mark, title, and tagline (visually centered)
              Center(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 24,
                    right: 24,
                    bottom: height * 0.06,
                  ),
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          HardwareLogoBadge(size: logoSize),
                          SizedBox(height: (height * 0.022).clamp(16.0, 24.0)),
                          Text(
                            'MY HARDWARE',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: titleFontSize,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary,
                              letterSpacing: 0.5,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'QUALITY THAT LASTS.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: taglineFontSize,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textSecondary,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Bottom slim copper progress indicator
              Positioned(
                left: 0,
                right: 0,
                bottom: bottomPadding,
                child: Center(
                  child: Container(
                    width: progressWidth,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: viewModel.progress,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.secondary,
                            borderRadius: BorderRadius.circular(2),
                          ),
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
    );
  }
}
