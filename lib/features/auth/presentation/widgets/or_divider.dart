import 'package:flutter/material.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({required this.label, super.key});
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: theme.dividerColor)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(label.toUpperCase(), style: theme.textTheme.labelMedium),
        ),
        Expanded(child: Container(height: 1, color: theme.dividerColor)),
      ],
    );
  }
}
