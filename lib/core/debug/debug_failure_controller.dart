import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_failure_controller.freezed.dart';
part 'debug_failure_controller.g.dart';

@freezed
abstract class DebugFlags with _$DebugFlags {
  const factory DebugFlags({
    @Default(false) bool failNextLoad,
    @Default(false) bool failNextSave,
  }) = _DebugFlags;
}

@Riverpod(keepAlive: true)
class DebugFailureController extends _$DebugFailureController {
  @override
  DebugFlags build() => const DebugFlags();

  void toggleFailNextLoad() {
    state = state.copyWith(failNextLoad: !state.failNextLoad);
  }

  void toggleFailNextSave() {
    state = state.copyWith(failNextSave: !state.failNextSave);
  }

  bool consumeFailNextLoad() {
    if (!state.failNextLoad) return false;
    state = state.copyWith(failNextLoad: false);
    return true;
  }

  bool consumeFailNextSave() {
    if (!state.failNextSave) return false;
    state = state.copyWith(failNextSave: false);
    return true;
  }
}
