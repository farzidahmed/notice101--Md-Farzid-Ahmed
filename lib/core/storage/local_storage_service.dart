import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'local_storage_service.g.dart';

class LocalStorageService {
  LocalStorageService(this._prefs);

  final SharedPreferences _prefs;

  static const String _readOverridesKey = 'notice_read_overrides_v1';
  static const String _themeModeKey = 'theme_mode_v1';

  Map<String, bool> loadReadOverrides() {
    final raw = _prefs.getString(_readOverridesKey);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((key, value) => MapEntry(key, value == true));
    } catch (_) {
      return {};
    }
  }

  Future<void> saveReadState(String id, bool isRead) async {
    final current = loadReadOverrides();
    current[id] = isRead;
    await _prefs.setString(_readOverridesKey, jsonEncode(current));
  }

  Future<void> saveAllRead(Iterable<String> ids) async {
    final current = loadReadOverrides();
    for (final id in ids) {
      current[id] = true;
    }
    await _prefs.setString(_readOverridesKey, jsonEncode(current));
  }

  ThemeMode loadThemeMode() {
    final value = _prefs.getString(_themeModeKey);
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> saveThemeMode(ThemeMode mode) {
    return _prefs.setString(_themeModeKey, mode.name);
  }
}

@Riverpod(keepAlive: true)
LocalStorageService localStorageService(Ref ref) {
  throw UnimplementedError(
    'localStorageServiceProvider must be overridden in ProviderScope.',
  );
}
