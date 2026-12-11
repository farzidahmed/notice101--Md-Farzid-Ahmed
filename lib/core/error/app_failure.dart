import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_failure.freezed.dart';

@freezed
sealed class AppFailure with _$AppFailure implements Exception {
  const factory AppFailure.network() = NetworkFailure;
  const factory AppFailure.saveFailed() = SaveFailedFailure;
  const factory AppFailure.unexpected() = UnexpectedFailure;
}
