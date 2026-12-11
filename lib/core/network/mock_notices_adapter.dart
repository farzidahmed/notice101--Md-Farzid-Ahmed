import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

typedef JsonAssetLoader = Future<String> Function();

class MockNoticesHttpAdapter implements HttpClientAdapter {
  MockNoticesHttpAdapter({
    JsonAssetLoader? assetLoader,
    Map<String, bool> Function()? initialReadOverrides,
    bool Function()? consumeFailNextLoad,
    bool Function()? consumeFailNextSave,
    this.fetchDelay = const Duration(seconds: 5),
    this.saveDelay = const Duration(milliseconds: 350),
  }) : _assetLoader =
           assetLoader ??
           (() => rootBundle.loadString('assets/mock/notices.json')),
       _initialReadOverrides = initialReadOverrides ?? (() => const {}),
       _consumeFailNextLoad = consumeFailNextLoad ?? (() => false),
       _consumeFailNextSave = consumeFailNextSave ?? (() => false);

  final JsonAssetLoader _assetLoader;
  final Map<String, bool> Function() _initialReadOverrides;
  final bool Function() _consumeFailNextLoad;
  final bool Function() _consumeFailNextSave;
  final Duration fetchDelay;
  final Duration saveDelay;

  List<Map<String, dynamic>>? _inMemoryNotices;

  Future<void> _ensureInitialized() async {
    if (_inMemoryNotices != null) return;
    final raw = await _assetLoader();
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = (decoded['notices'] as List<dynamic>)
        .cast<Map<String, dynamic>>();
    final overrides = _initialReadOverrides();

    _inMemoryNotices = list.map((item) {
      final copy = Map<String, dynamic>.from(item);
      final id = copy['id'] as String;
      if (overrides.containsKey(id)) {
        copy['is_read'] = overrides[id];
      }
      return copy;
    }).toList();
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final method = options.method.toUpperCase();
    final path = options.path;

    if (method == 'GET' && path == '/notices') {
      return _handleGetNotices(options.queryParameters['filter'] as String?);
    }
    if (method == 'POST' && path == '/notices/read-all') {
      return _handleMarkAllRead();
    }

    final singleReadMatch = RegExp(r'^/notices/([^/]+)/read$').firstMatch(path);
    if (method == 'POST' && singleReadMatch != null) {
      return _handleMarkSingleRead(singleReadMatch.group(1)!);
    }

    return _jsonResponse({'message': 'Endpoint not found'}, statusCode: 404);
  }

  Future<ResponseBody> _handleGetNotices(String? filter) async {
    if (fetchDelay > Duration.zero) {
      await Future<void>.delayed(fetchDelay);
    }
    if (_consumeFailNextLoad()) {
      return _jsonResponse({
        'message': 'Simulated network failure',
      }, statusCode: 503);
    }

    await _ensureInitialized();
    final notices = _inMemoryNotices!
        .where((n) => filter != 'unread' || n['is_read'] == false)
        .map((n) => Map<String, dynamic>.from(n))
        .toList();

    return _jsonResponse({
      'server_time': DateTime.now().toIso8601String(),
      'notices': notices,
    });
  }

  Future<ResponseBody> _handleMarkAllRead() async {
    final failure = await _checkSaveFailure();
    if (failure != null) return failure;

    await _ensureInitialized();
    var updated = 0;
    for (final notice in _inMemoryNotices!) {
      if (notice['is_read'] != true) {
        notice['is_read'] = true;
        updated++;
      }
    }
    return _jsonResponse({'updated': updated});
  }

  Future<ResponseBody> _handleMarkSingleRead(String id) async {
    final failure = await _checkSaveFailure();
    if (failure != null) return failure;

    await _ensureInitialized();
    final index = _inMemoryNotices!.indexWhere((n) => n['id'] == id);
    if (index == -1) {
      return _jsonResponse({'message': 'Notice not found'}, statusCode: 404);
    }

    _inMemoryNotices![index]['is_read'] = true;
    return _jsonResponse({'id': id, 'is_read': true});
  }

  Future<ResponseBody?> _checkSaveFailure() async {
    if (saveDelay > Duration.zero) {
      await Future<void>.delayed(saveDelay);
    }
    if (_consumeFailNextSave()) {
      return _jsonResponse({
        'message': 'Simulated save failure',
      }, statusCode: 500);
    }
    return null;
  }

  ResponseBody _jsonResponse(
    Map<String, dynamic> body, {
    int statusCode = 200,
  }) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
