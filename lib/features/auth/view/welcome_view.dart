import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/hardware_illustrations.dart';
import '../../../core/widgets/hardware_logo_badge.dart';
import '../../auth/view_model/welcome_viewmodel.dart';

/// Welcome screen introducing MY HARDWARE with Get Started and Login actions.
class WelcomeView extends StatelessWidget {
  final VoidCallback? onGetStarted;
  final VoidCallback? onLogin;

  const WelcomeView({
    super.key,
    this.onGetStarted,
    this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<WelcomeViewModel>()
      ..bindNavigation(
        onGetStarted: onGetStarted,
        onLogin: onLogin,
      );

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final height = constraints.maxHeight;
            final horizontalPadding = (width * 0.065).clamp(20.0, 28.0);
            final logoSize = (width * 0.115).clamp(40.0, 48.0);
            final cardHeight = (height * 0.43).clamp(240.0, 360.0);
            final headlineSize = (width * 0.072).clamp(24.0, 30.0);
            final subtitleSize = (width * 0.036).clamp(13.0, 15.0);

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 16,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 32,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Top brand header
                    Row(
                      children: [
                        HardwareLogoBadge(size: logoSize),
                        const SizedBox(width: 12),
                        Text(
                          'MY HARDWARE',
                          style: GoogleFonts.poppins(
                            fontSize: (width * 0.044).clamp(15.0, 18.0),
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // 2x2 Hardware illustration card
                    Container(
                      height: cardHeight,
                      padding: EdgeInsets.all((width * 0.06).clamp(18.0, 28.0)),
                      decoration: BoxDecoration(
                        color: AppColors.lightAccent,
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: const Column(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: HardwareIllustration(
                                    type: HardwareIllustrationType.drill,
                                  ),
                                ),
                                SizedBox(width: 16),
                                Expanded(
                                  child: HardwareIllustration(
                                    type: HardwareIllustrationType.paintBucket,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 16),
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: HardwareIllustration(
                                    type: HardwareIllustrationType.faucet,
                                  ),
                                ),
                                SizedBox(width: 16),
                                Expanded(
                                  child: HardwareIllustration(
                                    type: HardwareIllustrationType.hardHat,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Headline & subtitle
                    Column(
                      children: [
                        Text(
                          'Everything to build,\nfix and finish.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: headlineSize,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Plumbing, electrical, paints and tools\nfrom trusted brands, delivered to you.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: subtitleSize,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textSecondary,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    // Action buttons
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          height: 54,
                          child: ElevatedButton(
                            onPressed: viewModel.handleGetStarted,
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
                            child: const Text('Get Started'),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 54,
                          child: OutlinedButton(
                            onPressed: viewModel.handleLogin,
                            style: OutlinedButton.styleFrom(
                              backgroundColor: AppColors.card,
                              foregroundColor: AppColors.primary,
                              side: const BorderSide(
                                color: AppColors.textSecondary,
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
                            child: const Text('Login'),
                          ),
                        ),
                      ],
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
