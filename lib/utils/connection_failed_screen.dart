import 'package:material_ui/material_ui.dart';

import '../widgets/create_profile_widgets.dart';
import '../widgets/zemyora_background_widget.dart';
import 'colors.dart';
import 'styles.dart';

/// Reusable network / connection failure fallback screen.
class ConnectionFailedScreen extends StatelessWidget {
  const ConnectionFailedScreen({
    super.key,
    this.title = 'Connection Lost',
    this.message =
        'Unable to reach the server. Please check your internet connection and try again.',
    this.onRetry,
    this.retryLabel = 'Try Again',
  });

  final String title;
  final String message;
  final VoidCallback? onRetry;
  final String retryLabel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ZemyoraBackgroundWidget(
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 84,
                    height: 84,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.border),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.08),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.wifi_off_rounded,
                      size: 36,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: AppStyles.headline,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: AppStyles.bodyMuted,
                  ),
                  if (onRetry != null) ...[
                    const SizedBox(height: 28),
                    ZemyoraPrimaryButton(
                      label: retryLabel,
                      onPressed: onRetry,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
