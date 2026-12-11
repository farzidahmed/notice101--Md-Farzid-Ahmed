import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/l10n/locale_keys.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/notice.dart';

class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.activeFilter,
    required this.unreadCount,
    required this.onFilterSelected,
  });

  final NoticeFilter activeFilter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    final filters = <(NoticeFilter, String)>[
      (NoticeFilter.all, LocaleKeys.filterAll.tr()),
      (NoticeFilter.unread, LocaleKeys.filterUnread.tr()),
      (NoticeFilter.exams, LocaleKeys.categoryExams.tr()),
      (NoticeFilter.classes, LocaleKeys.categoryClasses.tr()),
    ];

    return Padding(
      padding: EdgeInsets.fromLTRB(
        spacing.lg + 4,
        spacing.xs,
        spacing.lg + 4,
        spacing.md + 2,
      ),
      child: Wrap(
        spacing: spacing.sm + 1,
        runSpacing: spacing.sm + 1,
        children: [
          for (final (filter, label) in filters)
            _FilterPill(
              label: label,
              isSelected: activeFilter == filter,
              badgeCount: filter == NoticeFilter.unread ? unreadCount : null,
              onTap: () => onFilterSelected(filter),
            ),
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.badgeCount,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final int? badgeCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final onPrimary = Theme.of(context).colorScheme.onPrimary;

    return Material(
      color: isSelected ? colors.primary : colors.surface,
      shape: StadiumBorder(
        side: BorderSide(
          color: isSelected ? colors.primary : colors.chipBorder,
          width: 1.2,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(spacing.pillRadius),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.md + 3,
            vertical: 7,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: 14,
                  color: isSelected ? onPrimary : colors.chipText,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
              if (badgeCount != null) ...[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? onPrimary.withValues(alpha: 0.22)
                        : colors.primarySoft,
                    borderRadius: BorderRadius.circular(spacing.pillRadius),
                  ),
                  child: Text(
                    '$badgeCount',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 11.5,
                      color: isSelected ? onPrimary : colors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
