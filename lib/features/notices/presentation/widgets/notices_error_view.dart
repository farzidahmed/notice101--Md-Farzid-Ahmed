import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/l10n/locale_keys.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

class NoticesErrorView extends StatelessWidget {
  const NoticesErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(spacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                color: colors.dangerSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.warning_amber_rounded,
                size: 40,
                color: isDark ? colors.danger : colors.mutedText,
              ),
            ),
            SizedBox(height: spacing.lg + 2),
            Text(
              LocaleKeys.errorTitle.tr(),
              textAlign: TextAlign.center,
              style: textTheme.titleMedium?.copyWith(
                fontSize: 17,
                color: colors.ink,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: spacing.xs + 2),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 255),
              child: Text(
                LocaleKeys.errorSubtitle.tr(),
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  fontSize: 14.5,
                  color: colors.mutedText,
                  height: 1.4,
                ),
              ),
            ),
            SizedBox(height: spacing.lg + 2),
            FilledButton(
              onPressed: onRetry,
              child: Text(LocaleKeys.retry.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
