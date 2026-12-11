import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:notice101/features/notices/domain/entities/notice.dart';

void main() {
  test('Notice localization returns Bangla and English strings', () {
    const notice = Notice(
      id: 'n_001',
      category: NoticeCategory.classes,
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: 'Body EN',
      bodyBn: 'Body BN',
      publishedAt: '09:45:00',
      isRead: false,
    );

    expect(notice.localizedTitle(const Locale('en')), 'Class rescheduled');
    expect(notice.localizedTitle(const Locale('bn')), 'ক্লাসের সময় পরিবর্তন');
  });
}
