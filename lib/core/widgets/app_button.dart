import 'package:flutter/material.dart';

enum AppButtonVariant { primary, secondary, ghost }

class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.loading = false,
    this.fullWidth = true,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final Widget? icon;
  final bool loading;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final child = loading
        ? const SizedBox.square(
            dimension: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : _Label(label: label, icon: icon);

    final pressed = loading ? null : onPressed;

    final button = switch (variant) {
      AppButtonVariant.primary => FilledButton(
        onPressed: pressed,
        child: child,
      ),
      AppButtonVariant.secondary => OutlinedButton(
        onPressed: pressed,
        child: child,
      ),
      AppButtonVariant.ghost => TextButton(onPressed: pressed, child: child),
    };

    return SizedBox(width: fullWidth ? double.infinity : null, child: button);
  }
}

class _Label extends StatelessWidget {
  const _Label({required this.label, this.icon});
  final String label;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    if (icon == null) return Text(label);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        IconTheme.merge(data: const IconThemeData(size: 18), child: icon!),
        const SizedBox(width: 10),
        Text(label),
      ],
    );
  }
}
