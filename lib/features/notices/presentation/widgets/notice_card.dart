import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/l10n/locale_keys.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/notice.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
  });

  final Notice notice;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final locale = context.locale;
    final isUnread = !notice.isRead;

    final categoryLabel = switch (notice.category) {
      NoticeCategory.exams => LocaleKeys.categoryExams.tr(),
      NoticeCategory.classes => LocaleKeys.categoryClasses.tr(),
      NoticeCategory.general => LocaleKeys.categoryGeneral.tr(),
    };

    final categoryIcon = switch (notice.category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.description_outlined,
    };

    final semanticsPrefix = isUnread
        ? LocaleKeys.semanticsUnreadNotice.tr()
        : LocaleKeys.semanticsReadNotice.tr();

    return Semantics(
      button: true,
      label: '$semanticsPrefix: ${notice.localizedTitle(locale)}',
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(spacing.cardRadius),
          border: Border.all(
            color: isExpanded
                ? colors.primary.withValues(alpha: 0.6)
                : (isUnread ? colors.unreadBorder : colors.cardBorder),
            width: 1.0,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(spacing.cardRadius),
            child: Padding(
              padding: EdgeInsets.all(spacing.md + 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 220),
                    opacity: isUnread ? 1.0 : 0.48,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: isUnread
                                ? colors.primarySoft
                                : colors.primarySoft.withValues(alpha: 0.45),
                            borderRadius: BorderRadius.circular(
                              spacing.iconBoxRadius,
                            ),
                          ),
                          child: Icon(
                            categoryIcon,
                            size: 24,
                            color: isUnread ? colors.ink : colors.mutedText,
                          ),
                        ),
                        SizedBox(width: spacing.md + 2),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                notice.localizedTitle(locale),
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(
                                      fontSize: 16,
                                      color: isUnread
                                          ? colors.ink
                                          : colors.mutedText,
                                      fontWeight: isUnread
                                          ? FontWeight.w700
                                          : FontWeight.w600,
                                      height: 1.22,
                                    ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${notice.formattedTime(locale)} · $categoryLabel',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      fontSize: 13.5,
                                      color: colors.mutedText,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        if (isUnread) ...[
                          SizedBox(width: spacing.sm + 2),
                          Text(
                            LocaleKeys.badgeNew.tr(),
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(
                                  fontSize: 14,
                                  color: colors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    alignment: Alignment.topCenter,
                    child: isExpanded
                        ? Padding(
                            padding: EdgeInsets.only(top: spacing.md),
                            child: Text(
                              notice.localizedBody(locale),
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontSize: 14.5,
                                    color: colors.ink.withValues(alpha: 0.85),
                                    height: 1.48,
                                  ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
