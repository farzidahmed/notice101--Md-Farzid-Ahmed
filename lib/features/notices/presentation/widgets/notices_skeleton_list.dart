import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/skeleton_box.dart';

class NoticesSkeletonList extends StatelessWidget {
  const NoticesSkeletonList({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        spacing.lg + 4,
        spacing.sm + 2,
        spacing.lg + 4,
        spacing.xl,
      ),
      itemCount: itemCount,
      separatorBuilder: (_, _) => SizedBox(height: spacing.lg),
      itemBuilder: (context, index) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SkeletonBox(height: 54, width: 54, borderRadius: 12),
            SizedBox(width: spacing.md + 2),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SkeletonBox(
                    height: 12,
                    width: double.infinity,
                    borderRadius: 6,
                  ),
                  SizedBox(height: spacing.sm + 2),
                  const SkeletonBox(height: 12, width: 118, borderRadius: 6),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
