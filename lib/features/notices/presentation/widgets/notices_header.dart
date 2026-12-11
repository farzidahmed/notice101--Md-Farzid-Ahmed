import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/l10n/locale_keys.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

class NoticesHeader extends StatelessWidget {
  const NoticesHeader({
    super.key,
    required this.showMarkAllRead,
    required this.canMarkAllRead,
    required this.isMarkingAllRead,
    required this.onMarkAllRead,
    required this.onOpenControls,
  });

  final bool showMarkAllRead;
  final bool canMarkAllRead;
  final bool isMarkingAllRead;
  final VoidCallback onMarkAllRead;
  final VoidCallback onOpenControls;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        spacing.lg + 4,
        spacing.md,
        spacing.lg + 4,
        spacing.xs + 2,
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onLongPress: onOpenControls,
              child: Text(
                LocaleKeys.noticesTitle.tr(),
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontSize: 24,
                  color: colors.ink,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
            ),
          ),
          if (showMarkAllRead)
            TextButton(
              onPressed: canMarkAllRead ? onMarkAllRead : null,
              style: TextButton.styleFrom(
                foregroundColor: colors.primary,
                disabledForegroundColor: colors.mutedText.withValues(
                  alpha: 0.45,
                ),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                padding: EdgeInsets.symmetric(
                  horizontal: spacing.xs,
                  vertical: spacing.xs,
                ),
              ),
              child: isMarkingAllRead
                  ? SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: colors.primary,
                      ),
                    )
                  : Text(
                      LocaleKeys.markAllRead.tr(),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
        ],
      ),
    );
  }
}
