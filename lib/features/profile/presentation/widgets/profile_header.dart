import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../auth/domain/entities/user.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({required this.user, super.key});
  final User user;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_roleLabel(user.role), style: theme.textTheme.labelMedium),
                const SizedBox(height: 8),
                Text(user.fullName, style: theme.textTheme.displaySmall),
                const SizedBox(height: 6),
                Text(user.email, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Icon(
                      user.isVerified
                          ? PhosphorIconsFill.sealCheck
                          : PhosphorIconsRegular.seal,
                      size: 14,
                      color: user.isVerified
                          ? AppColors.success
                          : theme.textTheme.bodySmall?.color,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      user.isVerified ? l.profileVerified : l.profileUnverified,
                      style: theme.textTheme.bodySmall,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text('·', style: theme.textTheme.bodySmall),
                    ),
                    Text(
                      l.profileMemberSince(Formatters.monthYear(user.joinedAt)),
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          _Avatar(user: user),
        ],
      ),
    );
  }

  String _roleLabel(UserRole role) => switch (role) {
    UserRole.owner => 'Owner',
    UserRole.manager => 'Manager',
    UserRole.employee => 'Employee',
    UserRole.viewer => 'Viewer',
  };
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.user});
  final User user;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final placeholder = ColoredBox(
      color: theme.colorScheme.surfaceContainerHighest,
      child: Center(
        child: Text(user.initials, style: theme.textTheme.titleLarge),
      ),
    );
    return SizedBox(
      width: 64,
      height: 64,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: theme.dividerColor),
        ),
        child: user.avatarUrl == null
            ? placeholder
            : CachedNetworkImage(
                imageUrl: user.avatarUrl!,
                fit: BoxFit.cover,
                placeholder: (_, _) => placeholder,
                errorWidget: (_, _, _) => placeholder,
              ),
      ),
    );
  }
}
