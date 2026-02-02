// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leaderboard_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LeaderboardEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? limit) loadLeaderboard,
    required TResult Function() refreshLeaderboard,
    required TResult Function() loadMoreLeaderboard,
    required TResult Function() getUserRank,
    required TResult Function() withdrawWeeklyPoints,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? limit)? loadLeaderboard,
    TResult? Function()? refreshLeaderboard,
    TResult? Function()? loadMoreLeaderboard,
    TResult? Function()? getUserRank,
    TResult? Function()? withdrawWeeklyPoints,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? limit)? loadLeaderboard,
    TResult Function()? refreshLeaderboard,
    TResult Function()? loadMoreLeaderboard,
    TResult Function()? getUserRank,
    TResult Function()? withdrawWeeklyPoints,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadLeaderboard value) loadLeaderboard,
    required TResult Function(RefreshLeaderboard value) refreshLeaderboard,
    required TResult Function(LoadMoreLeaderboard value) loadMoreLeaderboard,
    required TResult Function(GetUserRank value) getUserRank,
    required TResult Function(WithdrawWeeklyPoints value) withdrawWeeklyPoints,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadLeaderboard value)? loadLeaderboard,
    TResult? Function(RefreshLeaderboard value)? refreshLeaderboard,
    TResult? Function(LoadMoreLeaderboard value)? loadMoreLeaderboard,
    TResult? Function(GetUserRank value)? getUserRank,
    TResult? Function(WithdrawWeeklyPoints value)? withdrawWeeklyPoints,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadLeaderboard value)? loadLeaderboard,
    TResult Function(RefreshLeaderboard value)? refreshLeaderboard,
    TResult Function(LoadMoreLeaderboard value)? loadMoreLeaderboard,
    TResult Function(GetUserRank value)? getUserRank,
    TResult Function(WithdrawWeeklyPoints value)? withdrawWeeklyPoints,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeaderboardEventCopyWith<$Res> {
  factory $LeaderboardEventCopyWith(
          LeaderboardEvent value, $Res Function(LeaderboardEvent) then) =
      _$LeaderboardEventCopyWithImpl<$Res, LeaderboardEvent>;
}

/// @nodoc
class _$LeaderboardEventCopyWithImpl<$Res, $Val extends LeaderboardEvent>
    implements $LeaderboardEventCopyWith<$Res> {
  _$LeaderboardEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LeaderboardEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoadLeaderboardImplCopyWith<$Res> {
  factory _$$LoadLeaderboardImplCopyWith(_$LoadLeaderboardImpl value,
          $Res Function(_$LoadLeaderboardImpl) then) =
      __$$LoadLeaderboardImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? limit});
}

/// @nodoc
class __$$LoadLeaderboardImplCopyWithImpl<$Res>
    extends _$LeaderboardEventCopyWithImpl<$Res, _$LoadLeaderboardImpl>
    implements _$$LoadLeaderboardImplCopyWith<$Res> {
  __$$LoadLeaderboardImplCopyWithImpl(
      _$LoadLeaderboardImpl _value, $Res Function(_$LoadLeaderboardImpl) _then)
      : super(_value, _then);

  /// Create a copy of LeaderboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = freezed,
  }) {
    return _then(_$LoadLeaderboardImpl(
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$LoadLeaderboardImpl implements LoadLeaderboard {
  const _$LoadLeaderboardImpl({this.limit});

  @override
  final int? limit;

  @override
  String toString() {
    return 'LeaderboardEvent.loadLeaderboard(limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadLeaderboardImpl &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, limit);

  /// Create a copy of LeaderboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadLeaderboardImplCopyWith<_$LoadLeaderboardImpl> get copyWith =>
      __$$LoadLeaderboardImplCopyWithImpl<_$LoadLeaderboardImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? limit) loadLeaderboard,
    required TResult Function() refreshLeaderboard,
    required TResult Function() loadMoreLeaderboard,
    required TResult Function() getUserRank,
    required TResult Function() withdrawWeeklyPoints,
  }) {
    return loadLeaderboard(limit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? limit)? loadLeaderboard,
    TResult? Function()? refreshLeaderboard,
    TResult? Function()? loadMoreLeaderboard,
    TResult? Function()? getUserRank,
    TResult? Function()? withdrawWeeklyPoints,
  }) {
    return loadLeaderboard?.call(limit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? limit)? loadLeaderboard,
    TResult Function()? refreshLeaderboard,
    TResult Function()? loadMoreLeaderboard,
    TResult Function()? getUserRank,
    TResult Function()? withdrawWeeklyPoints,
    required TResult orElse(),
  }) {
    if (loadLeaderboard != null) {
      return loadLeaderboard(limit);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadLeaderboard value) loadLeaderboard,
    required TResult Function(RefreshLeaderboard value) refreshLeaderboard,
    required TResult Function(LoadMoreLeaderboard value) loadMoreLeaderboard,
    required TResult Function(GetUserRank value) getUserRank,
    required TResult Function(WithdrawWeeklyPoints value) withdrawWeeklyPoints,
  }) {
    return loadLeaderboard(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadLeaderboard value)? loadLeaderboard,
    TResult? Function(RefreshLeaderboard value)? refreshLeaderboard,
    TResult? Function(LoadMoreLeaderboard value)? loadMoreLeaderboard,
    TResult? Function(GetUserRank value)? getUserRank,
    TResult? Function(WithdrawWeeklyPoints value)? withdrawWeeklyPoints,
  }) {
    return loadLeaderboard?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadLeaderboard value)? loadLeaderboard,
    TResult Function(RefreshLeaderboard value)? refreshLeaderboard,
    TResult Function(LoadMoreLeaderboard value)? loadMoreLeaderboard,
    TResult Function(GetUserRank value)? getUserRank,
    TResult Function(WithdrawWeeklyPoints value)? withdrawWeeklyPoints,
    required TResult orElse(),
  }) {
    if (loadLeaderboard != null) {
      return loadLeaderboard(this);
    }
    return orElse();
  }
}

abstract class LoadLeaderboard implements LeaderboardEvent {
  const factory LoadLeaderboard({final int? limit}) = _$LoadLeaderboardImpl;

  int? get limit;

  /// Create a copy of LeaderboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadLeaderboardImplCopyWith<_$LoadLeaderboardImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RefreshLeaderboardImplCopyWith<$Res> {
  factory _$$RefreshLeaderboardImplCopyWith(_$RefreshLeaderboardImpl value,
          $Res Function(_$RefreshLeaderboardImpl) then) =
      __$$RefreshLeaderboardImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RefreshLeaderboardImplCopyWithImpl<$Res>
    extends _$LeaderboardEventCopyWithImpl<$Res, _$RefreshLeaderboardImpl>
    implements _$$RefreshLeaderboardImplCopyWith<$Res> {
  __$$RefreshLeaderboardImplCopyWithImpl(_$RefreshLeaderboardImpl _value,
      $Res Function(_$RefreshLeaderboardImpl) _then)
      : super(_value, _then);

  /// Create a copy of LeaderboardEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$RefreshLeaderboardImpl implements RefreshLeaderboard {
  const _$RefreshLeaderboardImpl();

  @override
  String toString() {
    return 'LeaderboardEvent.refreshLeaderboard()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RefreshLeaderboardImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? limit) loadLeaderboard,
    required TResult Function() refreshLeaderboard,
    required TResult Function() loadMoreLeaderboard,
    required TResult Function() getUserRank,
    required TResult Function() withdrawWeeklyPoints,
  }) {
    return refreshLeaderboard();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? limit)? loadLeaderboard,
    TResult? Function()? refreshLeaderboard,
    TResult? Function()? loadMoreLeaderboard,
    TResult? Function()? getUserRank,
    TResult? Function()? withdrawWeeklyPoints,
  }) {
    return refreshLeaderboard?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? limit)? loadLeaderboard,
    TResult Function()? refreshLeaderboard,
    TResult Function()? loadMoreLeaderboard,
    TResult Function()? getUserRank,
    TResult Function()? withdrawWeeklyPoints,
    required TResult orElse(),
  }) {
    if (refreshLeaderboard != null) {
      return refreshLeaderboard();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadLeaderboard value) loadLeaderboard,
    required TResult Function(RefreshLeaderboard value) refreshLeaderboard,
    required TResult Function(LoadMoreLeaderboard value) loadMoreLeaderboard,
    required TResult Function(GetUserRank value) getUserRank,
    required TResult Function(WithdrawWeeklyPoints value) withdrawWeeklyPoints,
  }) {
    return refreshLeaderboard(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadLeaderboard value)? loadLeaderboard,
    TResult? Function(RefreshLeaderboard value)? refreshLeaderboard,
    TResult? Function(LoadMoreLeaderboard value)? loadMoreLeaderboard,
    TResult? Function(GetUserRank value)? getUserRank,
    TResult? Function(WithdrawWeeklyPoints value)? withdrawWeeklyPoints,
  }) {
    return refreshLeaderboard?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadLeaderboard value)? loadLeaderboard,
    TResult Function(RefreshLeaderboard value)? refreshLeaderboard,
    TResult Function(LoadMoreLeaderboard value)? loadMoreLeaderboard,
    TResult Function(GetUserRank value)? getUserRank,
    TResult Function(WithdrawWeeklyPoints value)? withdrawWeeklyPoints,
    required TResult orElse(),
  }) {
    if (refreshLeaderboard != null) {
      return refreshLeaderboard(this);
    }
    return orElse();
  }
}

abstract class RefreshLeaderboard implements LeaderboardEvent {
  const factory RefreshLeaderboard() = _$RefreshLeaderboardImpl;
}

/// @nodoc
abstract class _$$LoadMoreLeaderboardImplCopyWith<$Res> {
  factory _$$LoadMoreLeaderboardImplCopyWith(_$LoadMoreLeaderboardImpl value,
          $Res Function(_$LoadMoreLeaderboardImpl) then) =
      __$$LoadMoreLeaderboardImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadMoreLeaderboardImplCopyWithImpl<$Res>
    extends _$LeaderboardEventCopyWithImpl<$Res, _$LoadMoreLeaderboardImpl>
    implements _$$LoadMoreLeaderboardImplCopyWith<$Res> {
  __$$LoadMoreLeaderboardImplCopyWithImpl(_$LoadMoreLeaderboardImpl _value,
      $Res Function(_$LoadMoreLeaderboardImpl) _then)
      : super(_value, _then);

  /// Create a copy of LeaderboardEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadMoreLeaderboardImpl implements LoadMoreLeaderboard {
  const _$LoadMoreLeaderboardImpl();

  @override
  String toString() {
    return 'LeaderboardEvent.loadMoreLeaderboard()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadMoreLeaderboardImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? limit) loadLeaderboard,
    required TResult Function() refreshLeaderboard,
    required TResult Function() loadMoreLeaderboard,
    required TResult Function() getUserRank,
    required TResult Function() withdrawWeeklyPoints,
  }) {
    return loadMoreLeaderboard();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? limit)? loadLeaderboard,
    TResult? Function()? refreshLeaderboard,
    TResult? Function()? loadMoreLeaderboard,
    TResult? Function()? getUserRank,
    TResult? Function()? withdrawWeeklyPoints,
  }) {
    return loadMoreLeaderboard?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? limit)? loadLeaderboard,
    TResult Function()? refreshLeaderboard,
    TResult Function()? loadMoreLeaderboard,
    TResult Function()? getUserRank,
    TResult Function()? withdrawWeeklyPoints,
    required TResult orElse(),
  }) {
    if (loadMoreLeaderboard != null) {
      return loadMoreLeaderboard();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadLeaderboard value) loadLeaderboard,
    required TResult Function(RefreshLeaderboard value) refreshLeaderboard,
    required TResult Function(LoadMoreLeaderboard value) loadMoreLeaderboard,
    required TResult Function(GetUserRank value) getUserRank,
    required TResult Function(WithdrawWeeklyPoints value) withdrawWeeklyPoints,
  }) {
    return loadMoreLeaderboard(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadLeaderboard value)? loadLeaderboard,
    TResult? Function(RefreshLeaderboard value)? refreshLeaderboard,
    TResult? Function(LoadMoreLeaderboard value)? loadMoreLeaderboard,
    TResult? Function(GetUserRank value)? getUserRank,
    TResult? Function(WithdrawWeeklyPoints value)? withdrawWeeklyPoints,
  }) {
    return loadMoreLeaderboard?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadLeaderboard value)? loadLeaderboard,
    TResult Function(RefreshLeaderboard value)? refreshLeaderboard,
    TResult Function(LoadMoreLeaderboard value)? loadMoreLeaderboard,
    TResult Function(GetUserRank value)? getUserRank,
    TResult Function(WithdrawWeeklyPoints value)? withdrawWeeklyPoints,
    required TResult orElse(),
  }) {
    if (loadMoreLeaderboard != null) {
      return loadMoreLeaderboard(this);
    }
    return orElse();
  }
}

abstract class LoadMoreLeaderboard implements LeaderboardEvent {
  const factory LoadMoreLeaderboard() = _$LoadMoreLeaderboardImpl;
}

/// @nodoc
abstract class _$$GetUserRankImplCopyWith<$Res> {
  factory _$$GetUserRankImplCopyWith(
          _$GetUserRankImpl value, $Res Function(_$GetUserRankImpl) then) =
      __$$GetUserRankImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetUserRankImplCopyWithImpl<$Res>
    extends _$LeaderboardEventCopyWithImpl<$Res, _$GetUserRankImpl>
    implements _$$GetUserRankImplCopyWith<$Res> {
  __$$GetUserRankImplCopyWithImpl(
      _$GetUserRankImpl _value, $Res Function(_$GetUserRankImpl) _then)
      : super(_value, _then);

  /// Create a copy of LeaderboardEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GetUserRankImpl implements GetUserRank {
  const _$GetUserRankImpl();

  @override
  String toString() {
    return 'LeaderboardEvent.getUserRank()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GetUserRankImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? limit) loadLeaderboard,
    required TResult Function() refreshLeaderboard,
    required TResult Function() loadMoreLeaderboard,
    required TResult Function() getUserRank,
    required TResult Function() withdrawWeeklyPoints,
  }) {
    return getUserRank();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? limit)? loadLeaderboard,
    TResult? Function()? refreshLeaderboard,
    TResult? Function()? loadMoreLeaderboard,
    TResult? Function()? getUserRank,
    TResult? Function()? withdrawWeeklyPoints,
  }) {
    return getUserRank?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? limit)? loadLeaderboard,
    TResult Function()? refreshLeaderboard,
    TResult Function()? loadMoreLeaderboard,
    TResult Function()? getUserRank,
    TResult Function()? withdrawWeeklyPoints,
    required TResult orElse(),
  }) {
    if (getUserRank != null) {
      return getUserRank();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadLeaderboard value) loadLeaderboard,
    required TResult Function(RefreshLeaderboard value) refreshLeaderboard,
    required TResult Function(LoadMoreLeaderboard value) loadMoreLeaderboard,
    required TResult Function(GetUserRank value) getUserRank,
    required TResult Function(WithdrawWeeklyPoints value) withdrawWeeklyPoints,
  }) {
    return getUserRank(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadLeaderboard value)? loadLeaderboard,
    TResult? Function(RefreshLeaderboard value)? refreshLeaderboard,
    TResult? Function(LoadMoreLeaderboard value)? loadMoreLeaderboard,
    TResult? Function(GetUserRank value)? getUserRank,
    TResult? Function(WithdrawWeeklyPoints value)? withdrawWeeklyPoints,
  }) {
    return getUserRank?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadLeaderboard value)? loadLeaderboard,
    TResult Function(RefreshLeaderboard value)? refreshLeaderboard,
    TResult Function(LoadMoreLeaderboard value)? loadMoreLeaderboard,
    TResult Function(GetUserRank value)? getUserRank,
    TResult Function(WithdrawWeeklyPoints value)? withdrawWeeklyPoints,
    required TResult orElse(),
  }) {
    if (getUserRank != null) {
      return getUserRank(this);
    }
    return orElse();
  }
}

abstract class GetUserRank implements LeaderboardEvent {
  const factory GetUserRank() = _$GetUserRankImpl;
}

/// @nodoc
abstract class _$$WithdrawWeeklyPointsImplCopyWith<$Res> {
  factory _$$WithdrawWeeklyPointsImplCopyWith(_$WithdrawWeeklyPointsImpl value,
          $Res Function(_$WithdrawWeeklyPointsImpl) then) =
      __$$WithdrawWeeklyPointsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$WithdrawWeeklyPointsImplCopyWithImpl<$Res>
    extends _$LeaderboardEventCopyWithImpl<$Res, _$WithdrawWeeklyPointsImpl>
    implements _$$WithdrawWeeklyPointsImplCopyWith<$Res> {
  __$$WithdrawWeeklyPointsImplCopyWithImpl(_$WithdrawWeeklyPointsImpl _value,
      $Res Function(_$WithdrawWeeklyPointsImpl) _then)
      : super(_value, _then);

  /// Create a copy of LeaderboardEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$WithdrawWeeklyPointsImpl implements WithdrawWeeklyPoints {
  const _$WithdrawWeeklyPointsImpl();

  @override
  String toString() {
    return 'LeaderboardEvent.withdrawWeeklyPoints()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WithdrawWeeklyPointsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? limit) loadLeaderboard,
    required TResult Function() refreshLeaderboard,
    required TResult Function() loadMoreLeaderboard,
    required TResult Function() getUserRank,
    required TResult Function() withdrawWeeklyPoints,
  }) {
    return withdrawWeeklyPoints();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? limit)? loadLeaderboard,
    TResult? Function()? refreshLeaderboard,
    TResult? Function()? loadMoreLeaderboard,
    TResult? Function()? getUserRank,
    TResult? Function()? withdrawWeeklyPoints,
  }) {
    return withdrawWeeklyPoints?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? limit)? loadLeaderboard,
    TResult Function()? refreshLeaderboard,
    TResult Function()? loadMoreLeaderboard,
    TResult Function()? getUserRank,
    TResult Function()? withdrawWeeklyPoints,
    required TResult orElse(),
  }) {
    if (withdrawWeeklyPoints != null) {
      return withdrawWeeklyPoints();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadLeaderboard value) loadLeaderboard,
    required TResult Function(RefreshLeaderboard value) refreshLeaderboard,
    required TResult Function(LoadMoreLeaderboard value) loadMoreLeaderboard,
    required TResult Function(GetUserRank value) getUserRank,
    required TResult Function(WithdrawWeeklyPoints value) withdrawWeeklyPoints,
  }) {
    return withdrawWeeklyPoints(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadLeaderboard value)? loadLeaderboard,
    TResult? Function(RefreshLeaderboard value)? refreshLeaderboard,
    TResult? Function(LoadMoreLeaderboard value)? loadMoreLeaderboard,
    TResult? Function(GetUserRank value)? getUserRank,
    TResult? Function(WithdrawWeeklyPoints value)? withdrawWeeklyPoints,
  }) {
    return withdrawWeeklyPoints?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadLeaderboard value)? loadLeaderboard,
    TResult Function(RefreshLeaderboard value)? refreshLeaderboard,
    TResult Function(LoadMoreLeaderboard value)? loadMoreLeaderboard,
    TResult Function(GetUserRank value)? getUserRank,
    TResult Function(WithdrawWeeklyPoints value)? withdrawWeeklyPoints,
    required TResult orElse(),
  }) {
    if (withdrawWeeklyPoints != null) {
      return withdrawWeeklyPoints(this);
    }
    return orElse();
  }
}

abstract class WithdrawWeeklyPoints implements LeaderboardEvent {
  const factory WithdrawWeeklyPoints() = _$WithdrawWeeklyPointsImpl;
}
