import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/entities/profile_snapshot.dart';
import '../bloc/profile_bloc.dart';
import '../widgets/business_row.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_skeleton.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () async {
            context.read<ProfileBloc>().add(const ProfileEvent.refreshed());
          },
          child: switch (state) {
            ProfileInitial() || ProfileLoading() => const ProfileSkeleton(),
            ProfileFailure() => ListView(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: [
                ErrorView(
                  message: l.profileLoadError,
                  retryLabel: l.profileRetry,
                  onRetry: () => context.read<ProfileBloc>().add(
                    const ProfileEvent.requested(),
                  ),
                ),
              ],
            ),
            ProfileLoaded(:final snapshot) => _LoadedView(snapshot: snapshot),
          },
        );
      },
    );
  }
}

class _LoadedView extends StatelessWidget {
  const _LoadedView({required this.snapshot});
  final ProfileSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final user = snapshot.user;
    final businesses = snapshot.businesses;

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        ProfileHeader(user: user),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionHeader(label: l.profileBusinessesHeading),
              if (businesses.isEmpty)
                EmptyState(
                  message: l.profileBusinessesEmptyTitle,
                  actionLabel: l.profileBusinessesEmptyAction,
                  onAction: () {
                    /* hook up business creation flow when added */
                  },
                )
              else
                Column(
                  children: [
                    for (var i = 0; i < businesses.length; i++) ...[
                      BusinessRow(business: businesses[i]),
                      if (i < businesses.length - 1) const Divider(),
                    ],
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}
