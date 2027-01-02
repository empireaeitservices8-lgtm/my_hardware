import 'package:material_ui/material_ui.dart';

import '../utils/colors.dart';

/// Reusable `#F7F7F1` warm ivory scaffold background with a soft top-left
/// sage [RadialGradient] wash.
class ZemyoraBackgroundWidget extends StatelessWidget {
  const ZemyoraBackgroundWidget({
    super.key,
    required this.child,
    this.backgroundColor = AppColors.background,
  });

  final Widget child;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: backgroundColor,
      child: Stack(
        fit: StackFit.expand,
        children: [
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(-0.85, -0.85),
                  radius: 1.15,
                  colors: [
                    AppColors.sageWash.withValues(alpha: 0.72),
                    AppColors.sageWashLight.withValues(alpha: 0.38),
                    backgroundColor.withValues(alpha: 0.0),
                  ],
                  stops: const [0.0, 0.45, 1.0],
                ),
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}
