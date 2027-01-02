import 'package:material_ui/material_ui.dart';

import '../utils/colors.dart';

/// Centered branded loading indicator widget.
class AppProgressWidget extends StatelessWidget {
  const AppProgressWidget({
    super.key,
    this.size = 32,
    this.strokeWidth = 3,
    this.color = AppColors.primary,
  });

  final double size;
  final double strokeWidth;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: size,
        height: size,
        child: CircularProgressIndicator(
          strokeWidth: strokeWidth,
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ),
    );
  }
}
