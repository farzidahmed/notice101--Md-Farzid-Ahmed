import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../storage/local_storage_service.dart';

part 'theme_mode_controller.g.dart';

@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  @override
  ThemeMode build() {
    return ref.watch(localStorageServiceProvider).loadThemeMode();
  }

  Future<void> toggleLightDark(Brightness currentPlatformBrightness) async {
    final currentlyDark = switch (state) {
      ThemeMode.dark => true,
      ThemeMode.light => false,
      ThemeMode.system => currentPlatformBrightness == Brightness.dark,
    };
    final next = currentlyDark ? ThemeMode.light : ThemeMode.dark;
    state = next;
    await ref.read(localStorageServiceProvider).saveThemeMode(next);
  }
}
