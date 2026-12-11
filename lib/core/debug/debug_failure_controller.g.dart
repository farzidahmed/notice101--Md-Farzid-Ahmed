// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_failure_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DebugFailureController)
final debugFailureControllerProvider = DebugFailureControllerProvider._();

final class DebugFailureControllerProvider
    extends $NotifierProvider<DebugFailureController, DebugFlags> {
  DebugFailureControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugFailureControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugFailureControllerHash();

  @$internal
  @override
  DebugFailureController create() => DebugFailureController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugFlags value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugFlags>(value),
    );
  }
}

String _$debugFailureControllerHash() =>
    r'e5e8ac3f13c40d37e50e2eb7bfe8afdacf296005';

abstract class _$DebugFailureController extends $Notifier<DebugFlags> {
  DebugFlags build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DebugFlags, DebugFlags>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DebugFlags, DebugFlags>,
              DebugFlags,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
