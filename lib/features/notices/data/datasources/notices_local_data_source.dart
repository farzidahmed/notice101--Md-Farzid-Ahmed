import '../../../../core/storage/local_storage_service.dart';

class NoticesLocalDataSource {
  NoticesLocalDataSource(this._storage);

  final LocalStorageService _storage;

  Map<String, bool> loadReadOverrides() => _storage.loadReadOverrides();

  Future<void> saveReadState(String id, bool isRead) =>
      _storage.saveReadState(id, isRead);

  Future<void> saveAllRead(Iterable<String> ids) => _storage.saveAllRead(ids);
}
