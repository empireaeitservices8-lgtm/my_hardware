import 'package:material_ui/material_ui.dart';

import 'colors.dart';

/// Branded date & time picker utilities.
class AppDatePicker {
  AppDatePicker._();

  /// Opens a themed Material date picker dialog.
  static Future<DateTime?> pickDate(
    BuildContext context, {
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    String? helpText,
  }) {
    final now = DateTime.now();
    return showDatePicker(
      context: context,
      initialDate: initialDate ?? now,
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime(now.year + 10),
      helpText: helpText,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: AppColors.primary,
                  onPrimary: AppColors.white,
                  secondary: AppColors.gold,
                  surface: AppColors.white,
                  onSurface: AppColors.textDark,
                ),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }

  /// Opens a themed Material time picker dialog.
  static Future<TimeOfDay?> pickTime(
    BuildContext context, {
    TimeOfDay? initialTime,
    String? helpText,
  }) {
    return showTimePicker(
      context: context,
      initialTime: initialTime ?? TimeOfDay.now(),
      helpText: helpText,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: AppColors.primary,
                  onPrimary: AppColors.white,
                  secondary: AppColors.gold,
                  surface: AppColors.white,
                  onSurface: AppColors.textDark,
                ),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
