import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:propflow_mobile/core/theme/app_theme.dart';

class SkeletonCard extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const SkeletonCard({
    super.key,
    this.width = double.infinity,
    this.height = 100,
    this.borderRadius = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppTheme.cardSurface,
      highlightColor: Colors.white,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppTheme.cardSurface,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

class DashboardSkeleton extends StatelessWidget {
  const DashboardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SkeletonCard(height: 180, borderRadius: 36),
          const SizedBox(height: 40),
          SkeletonCard(width: 150, height: 28, borderRadius: 8),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: SkeletonCard(height: 120, borderRadius: 28)),
              const SizedBox(width: 16),
              Expanded(child: SkeletonCard(height: 120, borderRadius: 28)),
            ],
          ),
          const SizedBox(height: 40),
          SkeletonCard(width: 100, height: 28, borderRadius: 8),
          const SizedBox(height: 16),
          const SkeletonCard(height: 80, borderRadius: 24),
          const SizedBox(height: 16),
          const SkeletonCard(height: 80, borderRadius: 24),
        ],
      ),
    );
  }
}
