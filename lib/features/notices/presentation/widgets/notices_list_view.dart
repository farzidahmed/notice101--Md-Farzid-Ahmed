import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/notice.dart';
import 'notice_card.dart';

class NoticesListView extends StatelessWidget {
  const NoticesListView({
    super.key,
    required this.notices,
    required this.expandedNoticeId,
    required this.onNoticeTap,
  });

  final List<Notice> notices;
  final String? expandedNoticeId;
  final ValueChanged<Notice> onNoticeTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        spacing.lg + 4,
        spacing.xs,
        spacing.lg + 4,
        spacing.xl,
      ),
      itemCount: notices.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final notice = notices[index];
        return NoticeCard(
          notice: notice,
          isExpanded: expandedNoticeId == notice.id,
          onTap: () => onNoticeTap(notice),
        );
      },
    );
  }
}
