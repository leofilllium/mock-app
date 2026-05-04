import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../theme/app_colors.dart';

class SkeletonBlock extends StatelessWidget {
  const SkeletonBlock({required this.height, this.width, super.key});

  final double height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width ?? double.infinity,
      color: Theme.of(context).brightness == Brightness.dark
          ? AppColors.paperDarkElevated
          : AppColors.paperElevated,
    );
  }
}

class SkeletonGroup extends StatelessWidget {
  const SkeletonGroup({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final base = dark ? AppColors.paperDarkElevated : AppColors.paperElevated;
    final highlight = dark ? AppColors.hairlineDark : AppColors.hairline;
    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: highlight,
      period: const Duration(milliseconds: 1400),
      child: child,
    );
  }
}
