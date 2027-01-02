import 'package:material_ui/material_ui.dart';

import 'app_palette.dart';
import 'brand_colors.dart';

/// Convenience top-level color facade combining [AppPalette] and [BrandColors].
class AppColors {
  AppColors._();

  static const Color background = BrandColors.scaffoldBackground;
  static const Color white = AppPalette.pureWhite;
  static const Color sageWash = AppPalette.sageWash;
  static const Color sageWashLight = AppPalette.sageWashLight;

  static const Color primary = BrandColors.primary;
  static const Color primaryDark = BrandColors.primaryPressed;

  static const Color gold = BrandColors.accent;
  static const Color goldDark = BrandColors.accentSecondary;
  static const Color goldLight = BrandColors.accentLight;

  static const Color border = BrandColors.border;
  static const Color textDark = BrandColors.textPrimary;
  static const Color textMuted = BrandColors.textMuted;

  static const Color success = AppPalette.success;
  static const Color warning = AppPalette.warning;
  static const Color error = AppPalette.error;
  static const Color info = AppPalette.info;

  static const Color transparent = Colors.transparent;
}
