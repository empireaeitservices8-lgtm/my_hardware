import 'package:material_ui/material_ui.dart';

import '../utils/colors.dart';
import '../utils/styles.dart';

/// Standard reusable button widget supporting filled and outlined variants.
class AppButtonWidget extends StatelessWidget {
  const AppButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
    this.isOutlined = false,
    this.isLoading = false,
    this.height = 50,
    this.borderRadius = 25,
    this.backgroundColor,
    this.textColor,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool isOutlined;
  final bool isLoading;
  final double height;
  final double borderRadius;
  final Color? backgroundColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final bg = backgroundColor ??
        (isOutlined ? Colors.transparent : AppColors.primary);
    final fg = textColor ?? (isOutlined ? AppColors.primary : AppColors.white);

    return SizedBox(
      width: double.infinity,
      height: height,
      child: Material(
        color: bg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: isOutlined
              ? BorderSide(color: fg, width: 1.3)
              : BorderSide.none,
        ),
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Center(
            child: isLoading
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      valueColor: AlwaysStoppedAnimation<Color>(fg),
                    ),
                  )
                : Text(
                    text,
                    style: AppStyles.button.copyWith(color: fg),
                  ),
          ),
        ),
      ),
    );
  }
}
