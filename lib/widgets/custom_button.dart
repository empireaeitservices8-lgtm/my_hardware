import 'package:material_ui/material_ui.dart';

import '../utils/colors.dart';
import '../utils/styles.dart';

/// Flexible custom button with optional icon, custom width, and loading state.
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.title,
    required this.onTap,
    this.width,
    this.height = 50,
    this.color = AppColors.primary,
    this.textColor = AppColors.white,
    this.borderColor,
    this.radius = 14,
    this.icon,
    this.isLoading = false,
  });

  final String title;
  final VoidCallback? onTap;
  final double? width;
  final double height;
  final Color color;
  final Color textColor;
  final Color? borderColor;
  final double radius;
  final Widget? icon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: textColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
            side: borderColor != null
                ? BorderSide(color: borderColor!)
                : BorderSide.none,
          ),
        ),
        child: isLoading
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  valueColor: AlwaysStoppedAnimation<Color>(textColor),
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    icon!,
                    const SizedBox(width: 8),
                  ],
                  Text(
                    title,
                    style: AppStyles.button.copyWith(color: textColor),
                  ),
                ],
              ),
      ),
    );
  }
}
