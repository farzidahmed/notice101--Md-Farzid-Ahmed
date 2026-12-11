import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/error/app_failure.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notices_repository.dart';

part 'notices_notifier.freezed.dart';
part 'notices_notifier.g.dart';

@freezed
sealed class NoticeFeedbackEvent with _$NoticeFeedbackEvent {
  const factory NoticeFeedbackEvent.markReadFailed({
    required int eventId,
    required String noticeId,
  }) = MarkReadFailedEvent;

  const factory NoticeFeedbackEvent.markAllFailed({required int eventId}) =
      MarkAllFailedEvent;
}

@freezed
abstract class NoticesViewState with _$NoticesViewState {
  const NoticesViewState._();

  const factory NoticesViewState({
    required List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter activeFilter,
    String? expandedNoticeId,
    @Default(<String>{}) Set<String> inFlightReadIds,
    @Default(false) bool isMarkingAllRead,
    NoticeFeedbackEvent? pendingFeedback,
  }) = _NoticesViewState;

  int get unreadCount => notices.where((n) => !n.isRead).length;

  bool get hasUnread => unreadCount > 0;

  List<Notice> get filteredNotices {
    return switch (activeFilter) {
      NoticeFilter.all => notices,
      NoticeFilter.unread =>
        notices.where((n) => !n.isRead || n.id == expandedNoticeId).toList(),
      NoticeFilter.exams =>
        notices.where((n) => n.category == NoticeCategory.exams).toList(),
      NoticeFilter.classes =>
        notices.where((n) => n.category == NoticeCategory.classes).toList(),
    };
  }
}

Duration? _noAutoRetry(int retryCount, Object error) => null;

@Riverpod(retry: _noAutoRetry)
class NoticesNotifier extends _$NoticesNotifier {
  int _feedbackCounter = 0;

  @override
  Future<NoticesViewState> build() async {
    final repository = ref.watch(noticesRepositoryProvider);
    final notices = await repository.fetchNotices();
    return NoticesViewState(notices: notices);
  }

  Future<void> refresh() async {
    final previousFilter = state.value?.activeFilter ?? NoticeFilter.all;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final notices = await ref.read(noticesRepositoryProvider).fetchNotices();
      return NoticesViewState(notices: notices, activeFilter: previousFilter);
    });
  }

  void setFilter(NoticeFilter filter) {
    final current = state.value;
    if (current == null || current.activeFilter == filter) return;
    state = AsyncData(
      current.copyWith(activeFilter: filter, expandedNoticeId: null),
    );
  }

  void clearPendingFeedback() {
    final current = state.value;
    if (current == null || current.pendingFeedback == null) return;
    state = AsyncData(current.copyWith(pendingFeedback: null));
  }

  Future<void> onNoticeTapped(Notice notice) async {
    final current = state.value;
    if (current == null) return;

    final isCurrentlyExpanded = current.expandedNoticeId == notice.id;
    final nextExpandedId = isCurrentlyExpanded ? null : notice.id;

    if (isCurrentlyExpanded || notice.isRead) {
      state = AsyncData(current.copyWith(expandedNoticeId: nextExpandedId));
      return;
    }

    await _optimisticMarkAsRead(
      noticeId: notice.id,
      expandedId: nextExpandedId,
    );
  }

  Future<void> retryMarkAsRead(String noticeId) async {
    final current = state.value;
    if (current == null) return;
    await _optimisticMarkAsRead(
      noticeId: noticeId,
      expandedId: current.expandedNoticeId,
    );
  }

  Future<void> _optimisticMarkAsRead({
    required String noticeId,
    required String? expandedId,
  }) async {
    final current = state.value;
    if (current == null) return;

    if (current.inFlightReadIds.contains(noticeId)) {
      state = AsyncData(current.copyWith(expandedNoticeId: expandedId));
      return;
    }

    final targetIndex = current.notices.indexWhere((n) => n.id == noticeId);
    if (targetIndex == -1) return;
    final target = current.notices[targetIndex];
    if (target.isRead) {
      state = AsyncData(current.copyWith(expandedNoticeId: expandedId));
      return;
    }

    final optimisticList = [...current.notices];
    optimisticList[targetIndex] = target.copyWith(isRead: true);

    state = AsyncData(
      current.copyWith(
        notices: optimisticList,
        expandedNoticeId: expandedId,
        inFlightReadIds: {...current.inFlightReadIds, noticeId},
      ),
    );

    try {
      await ref.read(noticesRepositoryProvider).markAsRead(noticeId);
      final latest = state.value;
      if (latest == null) return;
      final remainingInFlight = {...latest.inFlightReadIds}..remove(noticeId);
      state = AsyncData(latest.copyWith(inFlightReadIds: remainingInFlight));
    } on AppFailure {
      _rollbackSingleRead(noticeId: noticeId);
    }
  }

  void _rollbackSingleRead({required String noticeId}) {
    final latest = state.value;
    if (latest == null) return;

    final idx = latest.notices.indexWhere((n) => n.id == noticeId);
    final rolledBack = [...latest.notices];
    if (idx != -1) {
      rolledBack[idx] = rolledBack[idx].copyWith(isRead: false);
    }

    final remainingInFlight = {...latest.inFlightReadIds}..remove(noticeId);

    state = AsyncData(
      latest.copyWith(
        notices: rolledBack,
        inFlightReadIds: remainingInFlight,
        pendingFeedback: NoticeFeedbackEvent.markReadFailed(
          eventId: ++_feedbackCounter,
          noticeId: noticeId,
        ),
      ),
    );
  }

  Future<void> markAllAsRead() async {
    final current = state.value;
    if (current == null || current.isMarkingAllRead || !current.hasUnread) {
      return;
    }

    final previousNotices = current.notices;
    final optimisticNotices = current.notices
        .map((n) => n.isRead ? n : n.copyWith(isRead: true))
        .toList();

    state = AsyncData(
      current.copyWith(notices: optimisticNotices, isMarkingAllRead: true),
    );

    try {
      await ref.read(noticesRepositoryProvider).markAllAsRead();
      final latest = state.value;
      if (latest == null) return;
      state = AsyncData(latest.copyWith(isMarkingAllRead: false));
    } on AppFailure {
      final latest = state.value;
      if (latest == null) return;
      state = AsyncData(
        latest.copyWith(
          notices: previousNotices,
          isMarkingAllRead: false,
          pendingFeedback: NoticeFeedbackEvent.markAllFailed(
            eventId: ++_feedbackCounter,
          ),
        ),
      );
    }
  }
}
