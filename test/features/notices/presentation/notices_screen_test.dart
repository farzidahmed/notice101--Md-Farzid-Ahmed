import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notice101/core/error/app_failure.dart';
import 'package:notice101/core/storage/local_storage_service.dart';
import 'package:notice101/core/theme/app_theme.dart';
import 'package:notice101/features/notices/domain/entities/notice.dart';
import 'package:notice101/features/notices/domain/repositories/notices_repository.dart';
import 'package:notice101/features/notices/presentation/screens/notices_screen.dart';
import 'package:notice101/features/notices/presentation/widgets/notices_empty_view.dart';
import 'package:notice101/features/notices/presentation/widgets/notices_error_view.dart';
import 'package:notice101/features/notices/presentation/widgets/notices_skeleton_list.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockNoticesRepository extends Mock implements NoticesRepository {}

class _MapAssetLoader extends AssetLoader {
  const _MapAssetLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    return {
      'appTitle': 'Notice 101',
      'noticesTitle': 'Notices',
      'markAllRead': 'Mark all read',
      'filterAll': 'All',
      'filterUnread': 'Unread',
      'categoryExams': 'Exams',
      'categoryClasses': 'Classes',
      'categoryGeneral': 'General',
      'badgeNew': 'New',
      'emptyTitle': 'No notices yet',
      'emptySubtitle': 'New notices from your school show up here',
      'emptyUnreadTitle': "You're all caught up",
      'emptyUnreadSubtitle': 'No unread notices left right now',
      'emptyCategoryTitle': 'No notices in this category',
      'emptyCategorySubtitle': 'Try another filter or pull down to refresh',
      'errorTitle': "Couldn't load notices",
      'errorSubtitle': 'Check your connection and try again.',
      'retry': 'Retry',
      'retryUpper': 'RETRY',
      'saveFailedMessage': "Couldn't mark as read",
      'markAllFailedMessage': "Couldn't mark all as read",
      'debugFailNextLoad': 'Fail next load once',
      'debugFailNextSave': 'Fail next save once',
      'languageSwitch': 'বাংলায় দেখুন',
      'themeSwitchToDark': 'Dark mode',
      'themeSwitchToLight': 'Light mode',
      'semanticsUnreadNotice': 'Unread notice',
      'semanticsReadNotice': 'Read notice',
    };
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final sampleNotices = [
    const Notice(
      id: 'n_001',
      category: NoticeCategory.classes,
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: "Tomorrow's Math class moves from 4 PM to 5 PM.",
      bodyBn: 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
      publishedAt: '09:45:00',
      isRead: false,
    ),
    const Notice(
      id: 'n_002',
      category: NoticeCategory.general,
      titleEn: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      bodyEn: 'Classes will be off on Monday.',
      bodyBn: 'সোমবার ক্লাস বন্ধ থাকবে।',
      publishedAt: '11:59:59',
      isRead: true,
    ),
  ];

  Future<Widget> buildTestApp(NoticesRepository repo) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await EasyLocalization.ensureInitialized();

    return EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn')],
      path: 'unused',
      fallbackLocale: const Locale('en'),
      assetLoader: const _MapAssetLoader(),
      child: ProviderScope(
        overrides: [
          localStorageServiceProvider.overrideWithValue(
            LocalStorageService(prefs),
          ),
          noticesRepositoryProvider.overrideWithValue(repo),
        ],
        child: Builder(
          builder: (context) => MaterialApp(
            theme: AppTheme.light(),
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: const Locale('en'),
            home: const NoticesScreen(),
          ),
        ),
      ),
    );
  }

  group('NoticesScreen', () {
    testWidgets('shows skeleton loading while fetch is in progress', (
      tester,
    ) async {
      final repo = MockNoticesRepository();
      final completer = Completer<List<Notice>>();
      when(() => repo.fetchNotices()).thenAnswer((_) => completer.future);

      await tester.pumpWidget(await buildTestApp(repo));
      await tester.pump();

      expect(find.byType(NoticesSkeletonList), findsOneWidget);
      expect(find.text('Mark all read'), findsNothing);
      expect(find.byIcon(Icons.more_vert_rounded), findsNothing);

      completer.complete(sampleNotices);
      await tester.pumpAndSettle();

      expect(find.byType(NoticesSkeletonList), findsNothing);
      expect(find.text('Class rescheduled'), findsOneWidget);
      expect(find.text('New'), findsOneWidget);
      expect(find.text('Mark all read'), findsOneWidget);
    });

    testWidgets(
      'tapping unread notice expands in place and optimistically marks read',
      (tester) async {
        final repo = MockNoticesRepository();
        when(() => repo.fetchNotices()).thenAnswer((_) async => sampleNotices);
        when(() => repo.markAsRead('n_001')).thenAnswer((_) async {});

        await tester.pumpWidget(await buildTestApp(repo));
        await tester.pumpAndSettle();

        expect(find.text('1'), findsOneWidget);
        expect(
          find.text("Tomorrow's Math class moves from 4 PM to 5 PM."),
          findsNothing,
        );

        await tester.tap(find.text('Class rescheduled'));
        await tester.pumpAndSettle();

        expect(
          find.text("Tomorrow's Math class moves from 4 PM to 5 PM."),
          findsOneWidget,
        );
        expect(find.text('New'), findsNothing);
        expect(find.text('0'), findsOneWidget);
        verify(() => repo.markAsRead('n_001')).called(1);
      },
    );

    testWidgets('failed mark-as-read rolls back and shows Retry snackbar', (
      tester,
    ) async {
      final repo = MockNoticesRepository();
      when(() => repo.fetchNotices()).thenAnswer((_) async => sampleNotices);
      when(
        () => repo.markAsRead('n_001'),
      ).thenThrow(const AppFailure.saveFailed());

      await tester.pumpWidget(await buildTestApp(repo));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Class rescheduled'));
      await tester.pumpAndSettle();

      expect(find.text('New'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);
      expect(find.text("Couldn't mark as read"), findsOneWidget);
      expect(find.text('RETRY'), findsOneWidget);
    });

    testWidgets('shows Error view on fetch failure and recovers on Retry', (
      tester,
    ) async {
      final repo = MockNoticesRepository();
      var shouldFail = true;
      when(() => repo.fetchNotices()).thenAnswer((_) async {
        if (shouldFail) {
          shouldFail = false;
          throw const AppFailure.network();
        }
        return sampleNotices;
      });

      await tester.pumpWidget(await buildTestApp(repo));
      await tester.pumpAndSettle();

      expect(find.byType(NoticesErrorView), findsOneWidget);
      expect(find.text("Couldn't load notices"), findsOneWidget);

      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(find.byType(NoticesErrorView), findsNothing);
      expect(find.text('Class rescheduled'), findsOneWidget);
    });

    testWidgets('Unread filter shows friendly empty view when all read', (
      tester,
    ) async {
      final repo = MockNoticesRepository();
      when(
        () => repo.fetchNotices(),
      ).thenAnswer((_) async => [sampleNotices[1]]);

      await tester.pumpWidget(await buildTestApp(repo));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Unread'));
      await tester.pumpAndSettle();

      expect(find.byType(NoticesEmptyView), findsOneWidget);
      expect(find.text("You're all caught up"), findsOneWidget);
    });
  });
}
