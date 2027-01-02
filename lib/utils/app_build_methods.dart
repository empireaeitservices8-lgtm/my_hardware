import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../config/app_config.dart';
import 'colors.dart';

OverlayEntry? _activeToastEntry;
Timer? _activeToastTimer;

/// Displays a global floating bottom toast with a 1-second duration and max 3 lines.
/// Used for both validation feedback and status messages (avoiding inline form error text).
void showToast(
  String message, {
  bool isError = false,
  Duration duration = const Duration(seconds: 1),
}) {
  final trimmed = message.trim();
  if (trimmed.isEmpty) return;

  final overlayState = AppConfig.navKey.currentState?.overlay;
  if (overlayState == null) return;

  _dismissActiveToast();

  final entry = OverlayEntry(
    builder: (context) {
      final bottomInset = MediaQuery.of(context).viewInsets.bottom;
      final bottomPadding = MediaQuery.of(context).padding.bottom;

      return Positioned(
        left: 20,
        right: 20,
        bottom: (bottomInset > 0 ? bottomInset : bottomPadding) + 24,
        child: IgnorePointer(
          child: Material(
            color: Colors.transparent,
            child: Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 420),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: isError ? AppColors.error : AppColors.primaryDark,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.16),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isError
                          ? Icons.error_outline_rounded
                          : Icons.check_circle_outline_rounded,
                      color: AppColors.white,
                      size: 18,
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        trimmed,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );

  _activeToastEntry = entry;
  overlayState.insert(entry);
  _activeToastTimer = Timer(duration, _dismissActiveToast);
}

void _dismissActiveToast() {
  _activeToastTimer?.cancel();
  _activeToastTimer = null;
  _activeToastEntry?.remove();
  _activeToastEntry = null;
}
