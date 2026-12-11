import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/notices/data/repositories/notices_repository_impl.dart';
import '../../features/notices/domain/repositories/notices_repository.dart';
import '../storage/local_storage_service.dart';

List<Override> buildAppOverrides(SharedPreferences prefs) {
  return [
    localStorageServiceProvider.overrideWithValue(LocalStorageService(prefs)),
    noticesRepositoryProvider.overrideWith(
      (ref) => ref.watch(noticesRepositoryImplProvider),
    ),
  ];
}
