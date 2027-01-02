import 'package:material_ui/material_ui.dart';

import 'app_palette.dart';

/// Semantic brand color aliases mapped to [AppPalette].
class BrandColors {
  BrandColors._();

  static const Color scaffoldBackground = AppPalette.warmIvory;
  static const Color surface = AppPalette.pureWhite;
  static const Color sageRadialStart = AppPalette.sageWash;
  static const Color sageRadialMid = AppPalette.sageWashLight;

  static const Color primary = AppPalette.forestGreen;
  static const Color primaryPressed = AppPalette.forestGreenDark;

  static const Color accent = AppPalette.goldAccent;
  static const Color accentSecondary = AppPalette.goldAccentDeep;
  static const Color accentLight = AppPalette.goldHighlight;

  static const Color border = AppPalette.cardBorder;
  static const Color textPrimary = AppPalette.darkText;
  static const Color textMuted = AppPalette.mutedText;

  static const LinearGradient goldMetallicGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AppPalette.goldHighlight,
      AppPalette.goldAccent,
      AppPalette.goldAccentDeep,
    ],
  );

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AppPalette.forestGreen,
      AppPalette.forestGreenDark,
    ],
  );
}
