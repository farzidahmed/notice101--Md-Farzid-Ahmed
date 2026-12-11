// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_notifier.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFeedbackEvent {

 int get eventId;
/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<NoticeFeedbackEvent> get copyWith => _$NoticeFeedbackEventCopyWithImpl<NoticeFeedbackEvent>(this as NoticeFeedbackEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFeedbackEvent&&(identical(other.eventId, eventId) || other.eventId == eventId));
}


@override
int get hashCode => Object.hash(runtimeType,eventId);

@override
String toString() {
  return 'NoticeFeedbackEvent(eventId: $eventId)';
}


}

/// @nodoc
abstract mixin class $NoticeFeedbackEventCopyWith<$Res>  {
  factory $NoticeFeedbackEventCopyWith(NoticeFeedbackEvent value, $Res Function(NoticeFeedbackEvent) _then) = _$NoticeFeedbackEventCopyWithImpl;
@useResult
$Res call({
 int eventId
});




}
/// @nodoc
class _$NoticeFeedbackEventCopyWithImpl<$Res>
    implements $NoticeFeedbackEventCopyWith<$Res> {
  _$NoticeFeedbackEventCopyWithImpl(this._self, this._then);

  final NoticeFeedbackEvent _self;
  final $Res Function(NoticeFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,}) {
  return _then(_self.copyWith(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeFeedbackEvent].
extension NoticeFeedbackEventPatterns on NoticeFeedbackEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MarkReadFailedEvent value)?  markReadFailed,TResult Function( MarkAllFailedEvent value)?  markAllFailed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MarkReadFailedEvent() when markReadFailed != null:
return markReadFailed(_that);case MarkAllFailedEvent() when markAllFailed != null:
return markAllFailed(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MarkReadFailedEvent value)  markReadFailed,required TResult Function( MarkAllFailedEvent value)  markAllFailed,}){
final _that = this;
switch (_that) {
case MarkReadFailedEvent():
return markReadFailed(_that);case MarkAllFailedEvent():
return markAllFailed(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MarkReadFailedEvent value)?  markReadFailed,TResult? Function( MarkAllFailedEvent value)?  markAllFailed,}){
final _that = this;
switch (_that) {
case MarkReadFailedEvent() when markReadFailed != null:
return markReadFailed(_that);case MarkAllFailedEvent() when markAllFailed != null:
return markAllFailed(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int eventId,  String noticeId)?  markReadFailed,TResult Function( int eventId)?  markAllFailed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MarkReadFailedEvent() when markReadFailed != null:
return markReadFailed(_that.eventId,_that.noticeId);case MarkAllFailedEvent() when markAllFailed != null:
return markAllFailed(_that.eventId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int eventId,  String noticeId)  markReadFailed,required TResult Function( int eventId)  markAllFailed,}) {final _that = this;
switch (_that) {
case MarkReadFailedEvent():
return markReadFailed(_that.eventId,_that.noticeId);case MarkAllFailedEvent():
return markAllFailed(_that.eventId);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int eventId,  String noticeId)?  markReadFailed,TResult? Function( int eventId)?  markAllFailed,}) {final _that = this;
switch (_that) {
case MarkReadFailedEvent() when markReadFailed != null:
return markReadFailed(_that.eventId,_that.noticeId);case MarkAllFailedEvent() when markAllFailed != null:
return markAllFailed(_that.eventId);case _:
  return null;

}
}

}

/// @nodoc


class MarkReadFailedEvent implements NoticeFeedbackEvent {
  const MarkReadFailedEvent({required this.eventId, required this.noticeId});
  

@override final  int eventId;
 final  String noticeId;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkReadFailedEventCopyWith<MarkReadFailedEvent> get copyWith => _$MarkReadFailedEventCopyWithImpl<MarkReadFailedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkReadFailedEvent&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode => Object.hash(runtimeType,eventId,noticeId);

@override
String toString() {
  return 'NoticeFeedbackEvent.markReadFailed(eventId: $eventId, noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class $MarkReadFailedEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory $MarkReadFailedEventCopyWith(MarkReadFailedEvent value, $Res Function(MarkReadFailedEvent) _then) = _$MarkReadFailedEventCopyWithImpl;
@override @useResult
$Res call({
 int eventId, String noticeId
});




}
/// @nodoc
class _$MarkReadFailedEventCopyWithImpl<$Res>
    implements $MarkReadFailedEventCopyWith<$Res> {
  _$MarkReadFailedEventCopyWithImpl(this._self, this._then);

  final MarkReadFailedEvent _self;
  final $Res Function(MarkReadFailedEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? noticeId = null,}) {
  return _then(MarkReadFailedEvent(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarkAllFailedEvent implements NoticeFeedbackEvent {
  const MarkAllFailedEvent({required this.eventId});
  

@override final  int eventId;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkAllFailedEventCopyWith<MarkAllFailedEvent> get copyWith => _$MarkAllFailedEventCopyWithImpl<MarkAllFailedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkAllFailedEvent&&(identical(other.eventId, eventId) || other.eventId == eventId));
}


@override
int get hashCode => Object.hash(runtimeType,eventId);

@override
String toString() {
  return 'NoticeFeedbackEvent.markAllFailed(eventId: $eventId)';
}


}

/// @nodoc
abstract mixin class $MarkAllFailedEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory $MarkAllFailedEventCopyWith(MarkAllFailedEvent value, $Res Function(MarkAllFailedEvent) _then) = _$MarkAllFailedEventCopyWithImpl;
@override @useResult
$Res call({
 int eventId
});




}
/// @nodoc
class _$MarkAllFailedEventCopyWithImpl<$Res>
    implements $MarkAllFailedEventCopyWith<$Res> {
  _$MarkAllFailedEventCopyWithImpl(this._self, this._then);

  final MarkAllFailedEvent _self;
  final $Res Function(MarkAllFailedEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,}) {
  return _then(MarkAllFailedEvent(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$NoticesViewState {

 List<Notice> get notices; NoticeFilter get activeFilter; String? get expandedNoticeId; Set<String> get inFlightReadIds; bool get isMarkingAllRead; NoticeFeedbackEvent? get pendingFeedback;
/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesViewStateCopyWith<NoticesViewState> get copyWith => _$NoticesViewStateCopyWithImpl<NoticesViewState>(this as NoticesViewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesViewState&&const DeepCollectionEquality().equals(other.notices, notices)&&(identical(other.activeFilter, activeFilter) || other.activeFilter == activeFilter)&&(identical(other.expandedNoticeId, expandedNoticeId) || other.expandedNoticeId == expandedNoticeId)&&const DeepCollectionEquality().equals(other.inFlightReadIds, inFlightReadIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.pendingFeedback, pendingFeedback) || other.pendingFeedback == pendingFeedback));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(notices),activeFilter,expandedNoticeId,const DeepCollectionEquality().hash(inFlightReadIds),isMarkingAllRead,pendingFeedback);

@override
String toString() {
  return 'NoticesViewState(notices: $notices, activeFilter: $activeFilter, expandedNoticeId: $expandedNoticeId, inFlightReadIds: $inFlightReadIds, isMarkingAllRead: $isMarkingAllRead, pendingFeedback: $pendingFeedback)';
}


}

/// @nodoc
abstract mixin class $NoticesViewStateCopyWith<$Res>  {
  factory $NoticesViewStateCopyWith(NoticesViewState value, $Res Function(NoticesViewState) _then) = _$NoticesViewStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, NoticeFilter activeFilter, String? expandedNoticeId, Set<String> inFlightReadIds, bool isMarkingAllRead, NoticeFeedbackEvent? pendingFeedback
});


$NoticeFeedbackEventCopyWith<$Res>? get pendingFeedback;

}
/// @nodoc
class _$NoticesViewStateCopyWithImpl<$Res>
    implements $NoticesViewStateCopyWith<$Res> {
  _$NoticesViewStateCopyWithImpl(this._self, this._then);

  final NoticesViewState _self;
  final $Res Function(NoticesViewState) _then;

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? activeFilter = null,Object? expandedNoticeId = freezed,Object? inFlightReadIds = null,Object? isMarkingAllRead = null,Object? pendingFeedback = freezed,}) {
  return _then(NoticesViewState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,inFlightReadIds: null == inFlightReadIds ? _self.inFlightReadIds : inFlightReadIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,pendingFeedback: freezed == pendingFeedback ? _self.pendingFeedback : pendingFeedback // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}
/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get pendingFeedback {
    if (_self.pendingFeedback == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.pendingFeedback!, (value) {
    return _then(_self.copyWith(pendingFeedback: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticesViewState].
extension NoticesViewStatePatterns on NoticesViewState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesViewState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesViewState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesViewState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter activeFilter,  String? expandedNoticeId,  Set<String> inFlightReadIds,  bool isMarkingAllRead,  NoticeFeedbackEvent? pendingFeedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
return $default(_that.notices,_that.activeFilter,_that.expandedNoticeId,_that.inFlightReadIds,_that.isMarkingAllRead,_that.pendingFeedback);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter activeFilter,  String? expandedNoticeId,  Set<String> inFlightReadIds,  bool isMarkingAllRead,  NoticeFeedbackEvent? pendingFeedback)  $default,) {final _that = this;
switch (_that) {
case _NoticesViewState():
return $default(_that.notices,_that.activeFilter,_that.expandedNoticeId,_that.inFlightReadIds,_that.isMarkingAllRead,_that.pendingFeedback);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  NoticeFilter activeFilter,  String? expandedNoticeId,  Set<String> inFlightReadIds,  bool isMarkingAllRead,  NoticeFeedbackEvent? pendingFeedback)?  $default,) {final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
return $default(_that.notices,_that.activeFilter,_that.expandedNoticeId,_that.inFlightReadIds,_that.isMarkingAllRead,_that.pendingFeedback);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesViewState extends NoticesViewState {
  const _NoticesViewState({required  List<Notice> notices, this.activeFilter = NoticeFilter.all, this.expandedNoticeId,  Set<String> inFlightReadIds = const <String>{}, this.isMarkingAllRead = false, this.pendingFeedback}): _notices = notices,_inFlightReadIds = inFlightReadIds,super._();
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeFilter activeFilter;
@override final  String? expandedNoticeId;
 final  Set<String> _inFlightReadIds;
@override@JsonKey() Set<String> get inFlightReadIds {
  if (_inFlightReadIds is EqualUnmodifiableSetView) return _inFlightReadIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_inFlightReadIds);
}

@override@JsonKey() final  bool isMarkingAllRead;
@override final  NoticeFeedbackEvent? pendingFeedback;

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesViewStateCopyWith<_NoticesViewState> get copyWith => __$NoticesViewStateCopyWithImpl<_NoticesViewState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesViewState&&const DeepCollectionEquality().equals(other._notices, _notices)&&(identical(other.activeFilter, activeFilter) || other.activeFilter == activeFilter)&&(identical(other.expandedNoticeId, expandedNoticeId) || other.expandedNoticeId == expandedNoticeId)&&const DeepCollectionEquality().equals(other._inFlightReadIds, _inFlightReadIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.pendingFeedback, pendingFeedback) || other.pendingFeedback == pendingFeedback));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),activeFilter,expandedNoticeId,const DeepCollectionEquality().hash(_inFlightReadIds),isMarkingAllRead,pendingFeedback);

@override
String toString() {
  return 'NoticesViewState(notices: $notices, activeFilter: $activeFilter, expandedNoticeId: $expandedNoticeId, inFlightReadIds: $inFlightReadIds, isMarkingAllRead: $isMarkingAllRead, pendingFeedback: $pendingFeedback)';
}


}

/// @nodoc
abstract mixin class _$NoticesViewStateCopyWith<$Res> implements $NoticesViewStateCopyWith<$Res> {
  factory _$NoticesViewStateCopyWith(_NoticesViewState value, $Res Function(_NoticesViewState) _then) = __$NoticesViewStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, NoticeFilter activeFilter, String? expandedNoticeId, Set<String> inFlightReadIds, bool isMarkingAllRead, NoticeFeedbackEvent? pendingFeedback
});


@override $NoticeFeedbackEventCopyWith<$Res>? get pendingFeedback;

}
/// @nodoc
class __$NoticesViewStateCopyWithImpl<$Res>
    implements _$NoticesViewStateCopyWith<$Res> {
  __$NoticesViewStateCopyWithImpl(this._self, this._then);

  final _NoticesViewState _self;
  final $Res Function(_NoticesViewState) _then;

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? activeFilter = null,Object? expandedNoticeId = freezed,Object? inFlightReadIds = null,Object? isMarkingAllRead = null,Object? pendingFeedback = freezed,}) {
  return _then(_NoticesViewState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,inFlightReadIds: null == inFlightReadIds ? _self._inFlightReadIds : inFlightReadIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,pendingFeedback: freezed == pendingFeedback ? _self.pendingFeedback : pendingFeedback // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get pendingFeedback {
    if (_self.pendingFeedback == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.pendingFeedback!, (value) {
    return _then(_self.copyWith(pendingFeedback: value));
  });
}
}

// dart format on
