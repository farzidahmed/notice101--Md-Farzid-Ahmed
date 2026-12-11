// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticesNotifier)
final noticesProvider = NoticesNotifierProvider._();

final class NoticesNotifierProvider
    extends $AsyncNotifierProvider<NoticesNotifier, NoticesViewState> {
  NoticesNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noAutoRetry,
        name: r'noticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesNotifierHash();

  @$internal
  @override
  NoticesNotifier create() => NoticesNotifier();
}

String _$noticesNotifierHash() => r'dc772f3c736ea917363e847aec549891cd0cb3f4';

abstract class _$NoticesNotifier extends $AsyncNotifier<NoticesViewState> {
  FutureOr<NoticesViewState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<NoticesViewState>, NoticesViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticesViewState>, NoticesViewState>,
              AsyncValue<NoticesViewState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
