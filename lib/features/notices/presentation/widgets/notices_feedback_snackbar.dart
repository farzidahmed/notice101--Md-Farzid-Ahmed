import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/l10n/locale_keys.dart';
import '../providers/notices_notifier.dart';

void showNoticeFeedbackSnackbar(
  BuildContext context, {
  required NoticeFeedbackEvent event,
  required ValueChanged<String> onRetrySingle,
  required VoidCallback onRetryAll,
}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();

  final snackBar = switch (event) {
    MarkReadFailedEvent(:final noticeId) => SnackBar(
      content: Text(LocaleKeys.saveFailedMessage.tr()),
      action: SnackBarAction(
        label: LocaleKeys.retryUpper.tr(),
        onPressed: () => onRetrySingle(noticeId),
      ),
    ),
    MarkAllFailedEvent() => SnackBar(
      content: Text(LocaleKeys.markAllFailedMessage.tr()),
      action: SnackBarAction(
        label: LocaleKeys.retryUpper.tr(),
        onPressed: onRetryAll,
      ),
    ),
  };

  messenger.showSnackBar(snackBar);
}
