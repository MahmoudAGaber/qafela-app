// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'achievements_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AchievementsEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadAchievements,
    required TResult Function(bool showCompleted) setTab,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadAchievements,
    TResult? Function(bool showCompleted)? setTab,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadAchievements,
    TResult Function(bool showCompleted)? setTab,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadAchievements value) loadAchievements,
    required TResult Function(SetTab value) setTab,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadAchievements value)? loadAchievements,
    TResult? Function(SetTab value)? setTab,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadAchievements value)? loadAchievements,
    TResult Function(SetTab value)? setTab,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AchievementsEventCopyWith<$Res> {
  factory $AchievementsEventCopyWith(
          AchievementsEvent value, $Res Function(AchievementsEvent) then) =
      _$AchievementsEventCopyWithImpl<$Res, AchievementsEvent>;
}

/// @nodoc
class _$AchievementsEventCopyWithImpl<$Res, $Val extends AchievementsEvent>
    implements $AchievementsEventCopyWith<$Res> {
  _$AchievementsEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AchievementsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoadAchievementsImplCopyWith<$Res> {
  factory _$$LoadAchievementsImplCopyWith(_$LoadAchievementsImpl value,
          $Res Function(_$LoadAchievementsImpl) then) =
      __$$LoadAchievementsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadAchievementsImplCopyWithImpl<$Res>
    extends _$AchievementsEventCopyWithImpl<$Res, _$LoadAchievementsImpl>
    implements _$$LoadAchievementsImplCopyWith<$Res> {
  __$$LoadAchievementsImplCopyWithImpl(_$LoadAchievementsImpl _value,
      $Res Function(_$LoadAchievementsImpl) _then)
      : super(_value, _then);

  /// Create a copy of AchievementsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadAchievementsImpl implements LoadAchievements {
  const _$LoadAchievementsImpl();

  @override
  String toString() {
    return 'AchievementsEvent.loadAchievements()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadAchievementsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadAchievements,
    required TResult Function(bool showCompleted) setTab,
  }) {
    return loadAchievements();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadAchievements,
    TResult? Function(bool showCompleted)? setTab,
  }) {
    return loadAchievements?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadAchievements,
    TResult Function(bool showCompleted)? setTab,
    required TResult orElse(),
  }) {
    if (loadAchievements != null) {
      return loadAchievements();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadAchievements value) loadAchievements,
    required TResult Function(SetTab value) setTab,
  }) {
    return loadAchievements(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadAchievements value)? loadAchievements,
    TResult? Function(SetTab value)? setTab,
  }) {
    return loadAchievements?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadAchievements value)? loadAchievements,
    TResult Function(SetTab value)? setTab,
    required TResult orElse(),
  }) {
    if (loadAchievements != null) {
      return loadAchievements(this);
    }
    return orElse();
  }
}

abstract class LoadAchievements implements AchievementsEvent {
  const factory LoadAchievements() = _$LoadAchievementsImpl;
}

/// @nodoc
abstract class _$$SetTabImplCopyWith<$Res> {
  factory _$$SetTabImplCopyWith(
          _$SetTabImpl value, $Res Function(_$SetTabImpl) then) =
      __$$SetTabImplCopyWithImpl<$Res>;
  @useResult
  $Res call({bool showCompleted});
}

/// @nodoc
class __$$SetTabImplCopyWithImpl<$Res>
    extends _$AchievementsEventCopyWithImpl<$Res, _$SetTabImpl>
    implements _$$SetTabImplCopyWith<$Res> {
  __$$SetTabImplCopyWithImpl(
      _$SetTabImpl _value, $Res Function(_$SetTabImpl) _then)
      : super(_value, _then);

  /// Create a copy of AchievementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? showCompleted = null,
  }) {
    return _then(_$SetTabImpl(
      showCompleted: null == showCompleted
          ? _value.showCompleted
          : showCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$SetTabImpl implements SetTab {
  const _$SetTabImpl({required this.showCompleted});

  @override
  final bool showCompleted;

  @override
  String toString() {
    return 'AchievementsEvent.setTab(showCompleted: $showCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetTabImpl &&
            (identical(other.showCompleted, showCompleted) ||
                other.showCompleted == showCompleted));
  }

  @override
  int get hashCode => Object.hash(runtimeType, showCompleted);

  /// Create a copy of AchievementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetTabImplCopyWith<_$SetTabImpl> get copyWith =>
      __$$SetTabImplCopyWithImpl<_$SetTabImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadAchievements,
    required TResult Function(bool showCompleted) setTab,
  }) {
    return setTab(showCompleted);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadAchievements,
    TResult? Function(bool showCompleted)? setTab,
  }) {
    return setTab?.call(showCompleted);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadAchievements,
    TResult Function(bool showCompleted)? setTab,
    required TResult orElse(),
  }) {
    if (setTab != null) {
      return setTab(showCompleted);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadAchievements value) loadAchievements,
    required TResult Function(SetTab value) setTab,
  }) {
    return setTab(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadAchievements value)? loadAchievements,
    TResult? Function(SetTab value)? setTab,
  }) {
    return setTab?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadAchievements value)? loadAchievements,
    TResult Function(SetTab value)? setTab,
    required TResult orElse(),
  }) {
    if (setTab != null) {
      return setTab(this);
    }
    return orElse();
  }
}

abstract class SetTab implements AchievementsEvent {
  const factory SetTab({required final bool showCompleted}) = _$SetTabImpl;

  bool get showCompleted;

  /// Create a copy of AchievementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetTabImplCopyWith<_$SetTabImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
