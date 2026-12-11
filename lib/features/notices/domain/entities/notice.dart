import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

enum NoticeCategory { classes, exams, general }

enum NoticeFilter { all, unread, exams, classes }

@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
  }) = _Notice;

  String localizedTitle(Locale locale) =>
      locale.languageCode == 'bn' ? titleBn : titleEn;

  String localizedBody(Locale locale) =>
      locale.languageCode == 'bn' ? bodyBn : bodyEn;

  String formattedTime(Locale locale) {
    final parts = publishedAt.split(':');
    if (parts.length < 2) return publishedAt;
    final hour24 = int.tryParse(parts[0]) ?? 0;
    final minute = int.tryParse(parts[1]) ?? 0;
    final periodEn = hour24 >= 12 ? 'PM' : 'AM';
    final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
    final minutePadded = minute.toString().padLeft(2, '0');

    if (locale.languageCode == 'bn') {
      final bnPeriod = _banglaDayPeriod(hour24);
      return '$bnPeriod ${_toBanglaDigits('$hour12:$minutePadded')}';
    }
    return '$hour12:$minutePadded $periodEn';
  }

  static String _banglaDayPeriod(int hour24) {
    if (hour24 < 6) return 'রাত';
    if (hour24 < 12) return 'সকাল';
    if (hour24 < 16) return 'দুপুর';
    if (hour24 < 18) return 'বিকাল';
    if (hour24 < 20) return 'সন্ধ্যা';
    return 'রাত';
  }

  static String _toBanglaDigits(String input) {
    const enDigits = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const bnDigits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    var output = input;
    for (var i = 0; i < enDigits.length; i++) {
      output = output.replaceAll(enDigits[i], bnDigits[i]);
    }
    return output;
  }
}
