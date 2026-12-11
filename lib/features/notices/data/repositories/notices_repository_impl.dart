import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_client.dart';
import '../../../../core/storage/local_storage_service.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notices_repository.dart';
import '../datasources/notices_local_data_source.dart';
import '../datasources/notices_remote_data_source.dart';

part 'notices_repository_impl.g.dart';

class NoticesRepositoryImpl implements NoticesRepository {
  NoticesRepositoryImpl({
    required NoticesRemoteDataSource remoteDataSource,
    required NoticesLocalDataSource localDataSource,
  }) : _remote = remoteDataSource,
       _local = localDataSource;

  final NoticesRemoteDataSource _remote;
  final NoticesLocalDataSource _local;

  List<String> _cachedIds = const [];

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    final dtos = await _remote.fetchNotices(unreadOnly: unreadOnly);
    final overrides = _local.loadReadOverrides();
    final notices = dtos.map((dto) {
      final entity = dto.toDomain();
      final overridden = overrides[entity.id];
      return overridden != null ? entity.copyWith(isRead: overridden) : entity;
    }).toList();
    if (!unreadOnly) {
      _cachedIds = notices.map((n) => n.id).toList();
    }
    return notices;
  }

  @override
  Future<void> markAsRead(String id) async {
    await _remote.markAsRead(id);
    await _local.saveReadState(id, true);
  }

  @override
  Future<int> markAllAsRead() async {
    final updated = await _remote.markAllAsRead();
    if (_cachedIds.isNotEmpty) {
      await _local.saveAllRead(_cachedIds);
    }
    return updated;
  }
}

@Riverpod(keepAlive: true)
NoticesRepository noticesRepositoryImpl(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  final storage = ref.watch(localStorageServiceProvider);
  return NoticesRepositoryImpl(
    remoteDataSource: NoticesRemoteDataSource(dio),
    localDataSource: NoticesLocalDataSource(storage),
  );
}
