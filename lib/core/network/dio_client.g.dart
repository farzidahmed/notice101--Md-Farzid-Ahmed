// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dio_client.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(mockNoticesAdapter)
final mockNoticesAdapterProvider = MockNoticesAdapterProvider._();

final class MockNoticesAdapterProvider
    extends
        $FunctionalProvider<
          MockNoticesHttpAdapter,
          MockNoticesHttpAdapter,
          MockNoticesHttpAdapter
        >
    with $Provider<MockNoticesHttpAdapter> {
  MockNoticesAdapterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockNoticesAdapterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockNoticesAdapterHash();

  @$internal
  @override
  $ProviderElement<MockNoticesHttpAdapter> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MockNoticesHttpAdapter create(Ref ref) {
    return mockNoticesAdapter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockNoticesHttpAdapter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockNoticesHttpAdapter>(value),
    );
  }
}

String _$mockNoticesAdapterHash() =>
    r'32b673ff9c8f3ec6bda84dd3b8601cfe35512668';

@ProviderFor(dioClient)
final dioClientProvider = DioClientProvider._();

final class DioClientProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  DioClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioClientHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dioClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioClientHash() => r'cd40961c792aefd74e37c3d74d8896834056c1aa';
