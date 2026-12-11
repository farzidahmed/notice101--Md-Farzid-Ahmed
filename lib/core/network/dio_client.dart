import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../debug/debug_failure_controller.dart';
import '../storage/local_storage_service.dart';
import 'mock_notices_adapter.dart';

part 'dio_client.g.dart';

@Riverpod(keepAlive: true)
MockNoticesHttpAdapter mockNoticesAdapter(Ref ref) {
  final storage = ref.watch(localStorageServiceProvider);
  final debugNotifier = ref.read(debugFailureControllerProvider.notifier);

  return MockNoticesHttpAdapter(
    initialReadOverrides: storage.loadReadOverrides,
    consumeFailNextLoad: debugNotifier.consumeFailNextLoad,
    consumeFailNextSave: debugNotifier.consumeFailNextSave,
  );
}

@Riverpod(keepAlive: true)
Dio dioClient(Ref ref) {
  final adapter = ref.watch(mockNoticesAdapterProvider);
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://mock.notice101.local',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
  dio.httpClientAdapter = adapter;
  return dio;
}
