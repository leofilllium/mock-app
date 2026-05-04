import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../domain/entities/app_locale.dart';
import '../../domain/entities/app_theme_mode.dart';
import '../cubit/locale_cubit.dart';
import '../cubit/theme_cubit.dart';
import '../widgets/option_row.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      children: [
        Text(l.homeTabSettings, style: theme.textTheme.displaySmall),
        const SizedBox(height: 32),
        SectionHeader(label: l.settingsAppearanceHeading),
        BlocBuilder<ThemeCubit, AppThemeMode>(
          builder: (context, mode) => Column(
            children: [
              OptionRow(
                label: l.settingsThemeSystem,
                value: AppThemeMode.system,
                selected: mode == AppThemeMode.system,
                onTap: context.read<ThemeCubit>().change,
              ),
              const Divider(),
              OptionRow(
                label: l.settingsThemeLight,
                value: AppThemeMode.light,
                selected: mode == AppThemeMode.light,
                onTap: context.read<ThemeCubit>().change,
              ),
              const Divider(),
              OptionRow(
                label: l.settingsThemeDark,
                value: AppThemeMode.dark,
                selected: mode == AppThemeMode.dark,
                onTap: context.read<ThemeCubit>().change,
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        SectionHeader(label: l.settingsLanguageHeading),
        BlocBuilder<LocaleCubit, AppLocale>(
          builder: (context, locale) => Column(
            children: [
              OptionRow(
                label: l.settingsLanguageEnglish,
                value: AppLocale.en,
                selected: locale == AppLocale.en,
                onTap: context.read<LocaleCubit>().change,
              ),
              const Divider(),
              OptionRow(
                label: l.settingsLanguageRussian,
                value: AppLocale.ru,
                selected: locale == AppLocale.ru,
                onTap: context.read<LocaleCubit>().change,
              ),
              const Divider(),
              OptionRow(
                label: l.settingsLanguageUzbek,
                value: AppLocale.uz,
                selected: locale == AppLocale.uz,
                onTap: context.read<LocaleCubit>().change,
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        SectionHeader(label: l.settingsAccountHeading),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: AppButton(
            label: l.settingsLogout,
            variant: AppButtonVariant.secondary,
            onPressed: () => _confirmLogout(context, l),
          ),
        ),
        const SizedBox(height: 32),
        SectionHeader(label: l.settingsAboutHeading),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: _VersionLine(),
        ),
      ],
    );
  }

  Future<void> _confirmLogout(BuildContext context, AppLocalizations l) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.settingsLogoutConfirmTitle),
        content: Text(l.settingsLogoutConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.settingsCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.settingsLogoutConfirmCta),
          ),
        ],
      ),
    );
    if (confirmed ?? false) {
      if (!context.mounted) return;
      context.read<AuthBloc>().add(const AuthEvent.signOutRequested());
    }
  }
}

class _VersionLine extends StatelessWidget {
  const _VersionLine();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return FutureBuilder<PackageInfo>(
      future: PackageInfo.fromPlatform(),
      builder: (context, snapshot) {
        final version = snapshot.data?.version ?? '—';
        final build = snapshot.data?.buildNumber ?? '';
        final label = build.isEmpty ? version : '$version ($build)';
        return Text(
          l.settingsAboutVersion(label),
          style: theme.textTheme.bodyMedium,
        );
      },
    );
  }
}
