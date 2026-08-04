import 'package:flutter/material.dart';

import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/widgets/nubi_skeleton.dart';

class DashboardSkeleton extends StatelessWidget {
  const DashboardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(NubiSpace.lg),
      children: [
        Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NubiSkeleton(width: 180, height: 22),
                  SizedBox(height: NubiSpace.xs),
                  NubiSkeleton(width: 120, height: 14),
                ],
              ),
            ),
            const NubiSkeleton.circle(size: 44),
          ],
        ),
        const SizedBox(height: NubiSpace.lg),
        const NubiSkeleton(height: 150, radius: NubiRadius.card),
        const SizedBox(height: NubiSpace.lg),
        Row(
          children: List.generate(
            4,
            (i) => const Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: NubiSpace.xxs),
                child: Column(
                  children: [
                    NubiSkeleton.circle(size: 52),
                    SizedBox(height: NubiSpace.xs),
                    NubiSkeleton(width: 40, height: 10),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: NubiSpace.lg),
        const NubiSkeleton(height: 96, radius: NubiRadius.card),
        const SizedBox(height: NubiSpace.md),
        const NubiSkeleton(height: 130, radius: NubiRadius.card),
      ],
    );
  }
}