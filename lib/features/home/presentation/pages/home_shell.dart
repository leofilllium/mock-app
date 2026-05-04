import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../profile/presentation/bloc/profile_bloc.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../../../settings/presentation/pages/settings_page.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final auth = context.read<AuthBloc>().state;
    if (auth is! AuthAuthenticated) {
      return const SizedBox.shrink();
    }

    return BlocProvider(
      create: (_) =>
          ProfileBloc(getProfile: getIt(), userId: auth.session.user.id)
            ..add(const ProfileEvent.requested()),
      child: _ShellBody(index: _index, onIndexChanged: _setIndex, l: l),
    );
  }

  void _setIndex(int i) => setState(() => _index = i);
}

class _ShellBody extends StatelessWidget {
  const _ShellBody({
    required this.index,
    required this.onIndexChanged,
    required this.l,
  });

  final int index;
  final ValueChanged<int> onIndexChanged;
  final AppLocalizations l;

  static const _pages = <Widget>[ProfilePage(), SettingsPage()];

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 600;
    final body = SafeArea(child: _pages[index]);

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            _AppRail(index: index, onChanged: onIndexChanged, l: l),
            const VerticalDivider(width: 1),
            Expanded(child: body),
          ],
        ),
      );
    }

    return Scaffold(
      body: body,
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(height: 1),
          NavigationBar(
            selectedIndex: index,
            onDestinationSelected: onIndexChanged,
            destinations: [
              NavigationDestination(
                icon: const Icon(PhosphorIconsRegular.house),
                selectedIcon: const Icon(PhosphorIconsFill.house),
                label: l.homeTabMain,
              ),
              NavigationDestination(
                icon: const Icon(PhosphorIconsRegular.gearSix),
                selectedIcon: const Icon(PhosphorIconsFill.gearSix),
                label: l.homeTabSettings,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AppRail extends StatelessWidget {
  const _AppRail({
    required this.index,
    required this.onChanged,
    required this.l,
  });

  final int index;
  final ValueChanged<int> onChanged;
  final AppLocalizations l;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: 200,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 12, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.appName.toUpperCase(), style: theme.textTheme.labelMedium),
            const SizedBox(height: 32),
            const SectionHeader(label: 'Navigate'),
            _NavItem(
              label: l.homeTabMain,
              icon: PhosphorIconsRegular.house,
              selected: index == 0,
              onTap: () => onChanged(0),
            ),
            _NavItem(
              label: l.homeTabSettings,
              icon: PhosphorIconsRegular.gearSix,
              selected: index == 1,
              onTap: () => onChanged(1),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = selected ? theme.colorScheme.onSurface : theme.hintColor;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 12),
            Text(
              label,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: color,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
