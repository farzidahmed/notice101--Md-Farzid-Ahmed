import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/debug/debug_failure_controller.dart';
import '../../../../core/l10n/locale_keys.dart';
import '../../../../core/theme/theme_mode_controller.dart';

void showNoticesControlsSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    builder: (sheetContext) =>
        NoticesControlsSheet(onClose: () => Navigator.of(sheetContext).pop()),
  );
}

class NoticesControlsSheet extends ConsumerWidget {
  const NoticesControlsSheet({super.key, required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final debugFlags = ref.watch(debugFailureControllerProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SwitchListTile(
            title: Text(LocaleKeys.debugFailNextLoad.tr()),
            value: debugFlags.failNextLoad,
            onChanged: (_) => ref
                .read(debugFailureControllerProvider.notifier)
                .toggleFailNextLoad(),
          ),
          SwitchListTile(
            title: Text(LocaleKeys.debugFailNextSave.tr()),
            value: debugFlags.failNextSave,
            onChanged: (_) => ref
                .read(debugFailureControllerProvider.notifier)
                .toggleFailNextSave(),
          ),
          ListTile(
            leading: const Icon(Icons.translate_rounded),
            title: Text(LocaleKeys.languageSwitch.tr()),
            onTap: () async {
              final nextLocale = context.locale.languageCode == 'bn'
                  ? const Locale('en')
                  : const Locale('bn');
              onClose();
              await context.setLocale(nextLocale);
            },
          ),
          ListTile(
            leading: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
            title: Text(
              isDark
                  ? LocaleKeys.themeSwitchToLight.tr()
                  : LocaleKeys.themeSwitchToDark.tr(),
            ),
            onTap: () async {
              final brightness = MediaQuery.platformBrightnessOf(context);
              onClose();
              await ref
                  .read(themeModeControllerProvider.notifier)
                  .toggleLightDark(brightness);
            },
          ),
        ],
      ),
    );
  }
}
