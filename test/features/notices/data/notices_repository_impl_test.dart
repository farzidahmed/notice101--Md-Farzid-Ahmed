import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice101/core/error/app_failure.dart';
import 'package:notice101/core/network/mock_notices_adapter.dart';
import 'package:notice101/core/storage/local_storage_service.dart';
import 'package:notice101/features/notices/data/datasources/notices_local_data_source.dart';
import 'package:notice101/features/notices/data/datasources/notices_remote_data_source.dart';
import 'package:notice101/features/notices/data/repositories/notices_repository_impl.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final sampleJson = jsonEncode({
    'notices': [
      {
        'id': 'n_001',
        'category': 'classes',
        'title_en': 'Class rescheduled',
        'title_bn': 'ক্লাসের সময় পরিবর্তন',
        'body_en': 'Math moves to 5 PM.',
        'body_bn': 'গণিত ৫টায় হবে।',
        'published_at': '09:45:00',
        'is_read': false,
      },
      {
        'id': 'n_002',
        'category': 'general',
        'title_en': 'Holiday notice',
        'title_bn': 'ছুটির বিজ্ঞপ্তি',
        'body_en': 'Closed Monday.',
        'body_bn': 'সোমবার বন্ধ।',
        'published_at': '11:59:59',
        'is_read': true,
      },
    ],
  });

  group('NoticesRepositoryImpl + MockNoticesHttpAdapter', () {
    test('fetches notices and filters unread', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final storage = LocalStorageService(prefs);
      final adapter = MockNoticesHttpAdapter(
        assetLoader: () async => sampleJson,
        initialReadOverrides: storage.loadReadOverrides,
        fetchDelay: Duration.zero,
        saveDelay: Duration.zero,
      );
      final dio = Dio()..httpClientAdapter = adapter;
      final repo = NoticesRepositoryImpl(
        remoteDataSource: NoticesRemoteDataSource(dio),
        localDataSource: NoticesLocalDataSource(storage),
      );

      final all = await repo.fetchNotices();
      expect(all.length, 2);
      expect(all.first.isRead, isFalse);

      final unreadOnly = await repo.fetchNotices(unreadOnly: true);
      expect(unreadOnly.length, 1);
      expect(unreadOnly.first.id, 'n_001');
    });

    test('markAsRead updates memory and survives simulated restart', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final storage = LocalStorageService(prefs);

      final adapter1 = MockNoticesHttpAdapter(
        assetLoader: () async => sampleJson,
        initialReadOverrides: storage.loadReadOverrides,
        fetchDelay: Duration.zero,
        saveDelay: Duration.zero,
      );
      final repo1 = NoticesRepositoryImpl(
        remoteDataSource: NoticesRemoteDataSource(
          Dio()..httpClientAdapter = adapter1,
        ),
        localDataSource: NoticesLocalDataSource(storage),
      );

      await repo1.fetchNotices();
      await repo1.markAsRead('n_001');

      final adapter2 = MockNoticesHttpAdapter(
        assetLoader: () async => sampleJson,
        initialReadOverrides: storage.loadReadOverrides,
        fetchDelay: Duration.zero,
        saveDelay: Duration.zero,
      );
      final repo2 = NoticesRepositoryImpl(
        remoteDataSource: NoticesRemoteDataSource(
          Dio()..httpClientAdapter = adapter2,
        ),
        localDataSource: NoticesLocalDataSource(storage),
      );

      final afterRestart = await repo2.fetchNotices();
      expect(afterRestart.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
    });

    test(
      'failed save throws AppFailure.saveFailed and does not persist',
      () async {
        SharedPreferences.setMockInitialValues({});
        final prefs = await SharedPreferences.getInstance();
        final storage = LocalStorageService(prefs);
        var failSave = true;

        final adapter = MockNoticesHttpAdapter(
          assetLoader: () async => sampleJson,
          initialReadOverrides: storage.loadReadOverrides,
          consumeFailNextSave: () {
            final current = failSave;
            failSave = false;
            return current;
          },
          fetchDelay: Duration.zero,
          saveDelay: Duration.zero,
        );
        final repo = NoticesRepositoryImpl(
          remoteDataSource: NoticesRemoteDataSource(
            Dio()..httpClientAdapter = adapter,
          ),
          localDataSource: NoticesLocalDataSource(storage),
        );

        await repo.fetchNotices();
        await expectLater(
          () => repo.markAsRead('n_001'),
          throwsA(isA<SaveFailedFailure>()),
        );
        expect(storage.loadReadOverrides(), isEmpty);
      },
    );
  });
}
