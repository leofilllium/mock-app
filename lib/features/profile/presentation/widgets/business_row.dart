import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/entities/business.dart';

class BusinessRow extends StatelessWidget {
  const BusinessRow({required this.business, super.key});
  final Business business;

  String _statusLabel(BusinessStatus status, AppLocalizations l) =>
      switch (status) {
        BusinessStatus.active => l.profileStatusActive,
        BusinessStatus.suspended => l.profileStatusSuspended,
        BusinessStatus.pending => l.profileStatusPending,
      };

  Color _statusColor(BusinessStatus status, ThemeData theme) =>
      switch (status) {
        BusinessStatus.active => AppColors.success,
        BusinessStatus.suspended => theme.colorScheme.error,
        BusinessStatus.pending => AppColors.warning,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final dark = theme.brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Logo(url: business.logoUrl, fallback: business.name[0]),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        business.name,
                        style: theme.textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _StatusTag(
                      label: _statusLabel(business.status, l),
                      color: _statusColor(business.status, theme),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${business.industry} · ${business.location}',
                  style: theme.textTheme.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      Formatters.compactCurrency(business.monthlyRevenueUsd),
                      style: AppTypography.mono(dark: dark),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text('·', style: theme.textTheme.bodySmall),
                    ),
                    Text(
                      l.profileBusinessEmployees(business.employeeCount),
                      style: AppTypography.mono(
                        dark: dark,
                        size: 12,
                        weight: FontWeight.w400,
                      ).copyWith(color: theme.textTheme.bodySmall?.color),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.url, required this.fallback});
  final String? url;
  final String fallback;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final placeholder = ColoredBox(
      color: theme.colorScheme.surfaceContainerHighest,
      child: Center(
        child: Text(fallback.toUpperCase(), style: theme.textTheme.titleMedium),
      ),
    );
    final child = url == null
        ? placeholder
        : CachedNetworkImage(
            imageUrl: url!,
            fit: BoxFit.cover,
            placeholder: (_, _) => placeholder,
            errorWidget: (_, _, _) => placeholder,
          );
    return SizedBox(
      width: 44,
      height: 44,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: theme.dividerColor),
        ),
        child: child,
      ),
    );
  }
}

class _StatusTag extends StatelessWidget {
  const _StatusTag({required this.label, required this.color});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      label.toUpperCase(),
      style: theme.textTheme.labelMedium?.copyWith(color: color),
    );
  }
}
