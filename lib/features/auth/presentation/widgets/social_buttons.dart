import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../core/widgets/app_button.dart';

class SocialButtons extends StatelessWidget {
  const SocialButtons({
    required this.onGoogle,
    required this.onApple,
    required this.googleLabel,
    required this.appleLabel,
    this.disabled = false,
    super.key,
  });

  final VoidCallback onGoogle;
  final VoidCallback onApple;
  final String googleLabel;
  final String appleLabel;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppButton(
          label: googleLabel,
          variant: AppButtonVariant.secondary,
          icon: const Icon(PhosphorIconsBold.googleLogo),
          onPressed: disabled ? null : onGoogle,
        ),
        const SizedBox(height: 10),
        AppButton(
          label: appleLabel,
          variant: AppButtonVariant.secondary,
          icon: const Icon(PhosphorIconsFill.appleLogo),
          onPressed: disabled ? null : onApple,
        ),
      ],
    );
  }
}
