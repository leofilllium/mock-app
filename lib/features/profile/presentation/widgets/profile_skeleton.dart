import 'package:flutter/material.dart';

import '../../../../core/widgets/skeleton.dart';

class ProfileSkeleton extends StatelessWidget {
  const ProfileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SkeletonGroup(
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        children: [
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SkeletonBlock(height: 10, width: 60),
                    SizedBox(height: 12),
                    SkeletonBlock(height: 28, width: 220),
                    SizedBox(height: 10),
                    SkeletonBlock(height: 12, width: 180),
                  ],
                ),
              ),
              SizedBox(width: 16),
              SkeletonBlock(height: 64, width: 64),
            ],
          ),
          const SizedBox(height: 32),
          const SkeletonBlock(height: 10, width: 80),
          const SizedBox(height: 16),
          for (int i = 0; i < 4; i++) ...[
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Row(
                children: [
                  SkeletonBlock(height: 44, width: 44),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SkeletonBlock(height: 14, width: 180),
                        SizedBox(height: 8),
                        SkeletonBlock(height: 10, width: 240),
                        SizedBox(height: 10),
                        SkeletonBlock(height: 10, width: 140),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),
          ],
        ],
      ),
    );
  }
}
