import 'package:dio/dio.dart';

import '../../../../core/error/app_failure.dart';
import '../models/notice_dto.dart';

class NoticesRemoteDataSource {
  NoticesRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<NoticeDto>> fetchNotices({bool unreadOnly = false}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly ? {'filter': 'unread'} : null,
      );
      final rawList = response.data?['notices'];
      if (rawList is! List) {
        throw const AppFailure.network();
      }
      return rawList
          .cast<Map<String, dynamic>>()
          .map(NoticeDto.fromJson)
          .toList();
    } on DioException {
      throw const AppFailure.network();
    } catch (e) {
      if (e is AppFailure) rethrow;
      throw const AppFailure.unexpected();
    }
  }

  Future<void> markAsRead(String id) {
    return _runSave(() => _dio.post<Map<String, dynamic>>('/notices/$id/read'));
  }

  Future<int> markAllAsRead() {
    return _runSave(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      final updated = response.data?['updated'];
      return updated is int ? updated : 0;
    });
  }

  Future<T> _runSave<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on DioException {
      throw const AppFailure.saveFailed();
    } catch (e) {
      if (e is AppFailure) rethrow;
      throw const AppFailure.saveFailed();
    }
  }
}
