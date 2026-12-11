import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../providers/notices_notifier.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notices_controls_sheet.dart';
import '../widgets/notices_empty_view.dart';
import '../widgets/notices_error_view.dart';
import '../widgets/notices_feedback_snackbar.dart';
import '../widgets/notices_header.dart';
import '../widgets/notices_list_view.dart';
import '../widgets/notices_skeleton_list.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncState = ref.watch(noticesProvider);
    final colors = context.appColors;

    ref.listen(
      noticesProvider.select((value) => value.value?.pendingFeedback),
      (previous, next) {
        if (next == null || previous?.eventId == next.eventId) return;
        showNoticeFeedbackSnackbar(
          context,
          event: next,
          onRetrySingle: (id) =>
              ref.read(noticesProvider.notifier).retryMarkAsRead(id),
          onRetryAll: () => ref.read(noticesProvider.notifier).markAllAsRead(),
        );
        ref.read(noticesProvider.notifier).clearPendingFeedback();
      },
    );

    final viewState = asyncState.value;
    final hasLoadedNotices =
        !asyncState.isLoading &&
        !asyncState.hasError &&
        viewState != null &&
        viewState.notices.isNotEmpty;
    final canMarkAllRead =
        hasLoadedNotices && viewState.hasUnread && !viewState.isMarkingAllRead;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            NoticesHeader(
              showMarkAllRead: hasLoadedNotices,
              canMarkAllRead: canMarkAllRead,
              isMarkingAllRead: viewState?.isMarkingAllRead ?? false,
              onMarkAllRead: () =>
                  ref.read(noticesProvider.notifier).markAllAsRead(),
              onOpenControls: () => showNoticesControlsSheet(context),
            ),
            if (hasLoadedNotices)
              NoticeFilterBar(
                activeFilter: viewState.activeFilter,
                unreadCount: viewState.unreadCount,
                onFilterSelected: (filter) =>
                    ref.read(noticesProvider.notifier).setFilter(filter),
              ),
            Expanded(
              child: RefreshIndicator(
                color: colors.primary,
                onRefresh: () => ref.read(noticesProvider.notifier).refresh(),
                child: asyncState.when(
                  loading: () => const NoticesSkeletonList(),
                  error: (_, _) => NoticesErrorView(
                    onRetry: () => ref.read(noticesProvider.notifier).refresh(),
                  ),
                  data: (state) {
                    final visibleNotices = state.filteredNotices;
                    if (visibleNotices.isEmpty) {
                      return NoticesEmptyView(
                        activeFilter: state.activeFilter,
                        totalNoticesCount: state.notices.length,
                      );
                    }
                    return NoticesListView(
                      notices: visibleNotices,
                      expandedNoticeId: state.expandedNoticeId,
                      onNoticeTap: (notice) => ref
                          .read(noticesProvider.notifier)
                          .onNoticeTapped(notice),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
