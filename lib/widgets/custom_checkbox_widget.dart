import 'package:material_ui/material_ui.dart';

import '../utils/colors.dart';
import '../utils/styles.dart';

/// Branded custom checkbox widget with optional label.
class CustomCheckboxWidget extends StatelessWidget {
  const CustomCheckboxWidget({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.activeColor = AppColors.primary,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;
  final Color activeColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onChanged == null ? null : () => onChanged!(!value),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: value ? activeColor : AppColors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: value ? activeColor : AppColors.border,
                  width: 1.5,
                ),
              ),
              child: value
                  ? const Icon(
                      Icons.check_rounded,
                      size: 14,
                      color: AppColors.white,
                    )
                  : null,
            ),
            if (label != null && label!.isNotEmpty) ...[
              const SizedBox(width: 10),
              Flexible(
                child: Text(label!, style: AppStyles.body),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
