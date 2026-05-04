import 'package:flutter/material.dart';

import '../../../../l10n/generated/app_localizations.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.appName.toUpperCase(), style: theme.textTheme.labelMedium),
              const Spacer(),
              const LinearProgressIndicator(minHeight: 1),
            ],
          ),
        ),
      ),
    );
  }
}
