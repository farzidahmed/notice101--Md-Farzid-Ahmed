import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/l10n/locale_keys.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/notice.dart';

class NoticesEmptyView extends StatelessWidget {
  const NoticesEmptyView({
    super.key,
    required this.activeFilter,
    required this.totalNoticesCount,
  });

  final NoticeFilter activeFilter;
  final int totalNoticesCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final (titleKey, subtitleKey, icon) = switch (activeFilter) {
      NoticeFilter.unread when totalNoticesCount > 0 => (
        LocaleKeys.emptyUnreadTitle,
        LocaleKeys.emptyUnreadSubtitle,
        Icons.done_all_rounded,
      ),
      NoticeFilter.exams || NoticeFilter.classes when totalNoticesCount > 0 => (
        LocaleKeys.emptyCategoryTitle,
        LocaleKeys.emptyCategorySubtitle,
        Icons.campaign_outlined,
      ),
      _ => (
        LocaleKeys.emptyTitle,
        LocaleKeys.emptySubtitle,
        Icons.campaign_rounded,
      ),
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(spacing.xl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 92,
                      height: 92,
                      decoration: BoxDecoration(
                        color: colors.primarySoft,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        icon,
                        size: 42,
                        color: isDark
                            ? colors.primary
                            : colors.ink.withValues(alpha: 0.72),
                      ),
                    ),
                    SizedBox(height: spacing.lg + 2),
                    Text(
                      titleKey.tr(),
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
                        subtitleKey.tr(),
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          fontSize: 14.5,
                          color: colors.mutedText,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
