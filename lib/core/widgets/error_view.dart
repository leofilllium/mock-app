import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import 'app_button.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({
    required this.message,
    this.retryLabel,
    this.onRetry,
    super.key,
  });

  final String message;
  final String? retryLabel;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            PhosphorIconsRegular.warningOctagon,
            size: 22,
            color: theme.colorScheme.error,
          ),
          const SizedBox(height: 12),
          Text(message, style: theme.textTheme.bodyLarge),
          if (retryLabel != null && onRetry != null) ...[
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: AppButton(
                label: retryLabel!,
                onPressed: onRetry,
                variant: AppButtonVariant.secondary,
                fullWidth: false,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
