// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_lookup_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ProductLookupEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Fetch value) fetch,
    required TResult Function(_Search value) search,
    required TResult Function(_ApplyLocationFilter value) applyLocationFilter,
    required TResult Function(_ApplyFilter value) applyFilter,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_Search value)? search,
    TResult? Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult? Function(_ApplyFilter value)? applyFilter,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_Search value)? search,
    TResult Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult Function(_ApplyFilter value)? applyFilter,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductLookupEventCopyWith<$Res> {
  factory $ProductLookupEventCopyWith(
          ProductLookupEvent value, $Res Function(ProductLookupEvent) then) =
      _$ProductLookupEventCopyWithImpl<$Res, ProductLookupEvent>;
}

/// @nodoc
class _$ProductLookupEventCopyWithImpl<$Res, $Val extends ProductLookupEvent>
    implements $ProductLookupEventCopyWith<$Res> {
  _$ProductLookupEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$FetchImplCopyWith<$Res> {
  factory _$$FetchImplCopyWith(
          _$FetchImpl value, $Res Function(_$FetchImpl) then) =
      __$$FetchImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$FetchImplCopyWithImpl<$Res>
    extends _$ProductLookupEventCopyWithImpl<$Res, _$FetchImpl>
    implements _$$FetchImplCopyWith<$Res> {
  __$$FetchImplCopyWithImpl(
      _$FetchImpl _value, $Res Function(_$FetchImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$FetchImpl implements _Fetch {
  const _$FetchImpl();

  @override
  String toString() {
    return 'ProductLookupEvent.fetch()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$FetchImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
  }) {
    return fetch();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
  }) {
    return fetch?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    required TResult orElse(),
  }) {
    if (fetch != null) {
      return fetch();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Fetch value) fetch,
    required TResult Function(_Search value) search,
    required TResult Function(_ApplyLocationFilter value) applyLocationFilter,
    required TResult Function(_ApplyFilter value) applyFilter,
  }) {
    return fetch(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_Search value)? search,
    TResult? Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult? Function(_ApplyFilter value)? applyFilter,
  }) {
    return fetch?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_Search value)? search,
    TResult Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult Function(_ApplyFilter value)? applyFilter,
    required TResult orElse(),
  }) {
    if (fetch != null) {
      return fetch(this);
    }
    return orElse();
  }
}

abstract class _Fetch implements ProductLookupEvent {
  const factory _Fetch() = _$FetchImpl;
}

/// @nodoc
abstract class _$$SearchImplCopyWith<$Res> {
  factory _$$SearchImplCopyWith(
          _$SearchImpl value, $Res Function(_$SearchImpl) then) =
      __$$SearchImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String keyword});
}

/// @nodoc
class __$$SearchImplCopyWithImpl<$Res>
    extends _$ProductLookupEventCopyWithImpl<$Res, _$SearchImpl>
    implements _$$SearchImplCopyWith<$Res> {
  __$$SearchImplCopyWithImpl(
      _$SearchImpl _value, $Res Function(_$SearchImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? keyword = null,
  }) {
    return _then(_$SearchImpl(
      null == keyword
          ? _value.keyword
          : keyword // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SearchImpl implements _Search {
  const _$SearchImpl(this.keyword);

  @override
  final String keyword;

  @override
  String toString() {
    return 'ProductLookupEvent.search(keyword: $keyword)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchImpl &&
            (identical(other.keyword, keyword) || other.keyword == keyword));
  }

  @override
  int get hashCode => Object.hash(runtimeType, keyword);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchImplCopyWith<_$SearchImpl> get copyWith =>
      __$$SearchImplCopyWithImpl<_$SearchImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
  }) {
    return search(keyword);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
  }) {
    return search?.call(keyword);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    required TResult orElse(),
  }) {
    if (search != null) {
      return search(keyword);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Fetch value) fetch,
    required TResult Function(_Search value) search,
    required TResult Function(_ApplyLocationFilter value) applyLocationFilter,
    required TResult Function(_ApplyFilter value) applyFilter,
  }) {
    return search(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_Search value)? search,
    TResult? Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult? Function(_ApplyFilter value)? applyFilter,
  }) {
    return search?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_Search value)? search,
    TResult Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult Function(_ApplyFilter value)? applyFilter,
    required TResult orElse(),
  }) {
    if (search != null) {
      return search(this);
    }
    return orElse();
  }
}

abstract class _Search implements ProductLookupEvent {
  const factory _Search(final String keyword) = _$SearchImpl;

  String get keyword;
  @JsonKey(ignore: true)
  _$$SearchImplCopyWith<_$SearchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ApplyLocationFilterImplCopyWith<$Res> {
  factory _$$ApplyLocationFilterImplCopyWith(_$ApplyLocationFilterImpl value,
          $Res Function(_$ApplyLocationFilterImpl) then) =
      __$$ApplyLocationFilterImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? rackId, int? shelfId, int? locationId, bool onlyUnassigned});
}

/// @nodoc
class __$$ApplyLocationFilterImplCopyWithImpl<$Res>
    extends _$ProductLookupEventCopyWithImpl<$Res, _$ApplyLocationFilterImpl>
    implements _$$ApplyLocationFilterImplCopyWith<$Res> {
  __$$ApplyLocationFilterImplCopyWithImpl(_$ApplyLocationFilterImpl _value,
      $Res Function(_$ApplyLocationFilterImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rackId = freezed,
    Object? shelfId = freezed,
    Object? locationId = freezed,
    Object? onlyUnassigned = null,
  }) {
    return _then(_$ApplyLocationFilterImpl(
      rackId: freezed == rackId
          ? _value.rackId
          : rackId // ignore: cast_nullable_to_non_nullable
              as int?,
      shelfId: freezed == shelfId
          ? _value.shelfId
          : shelfId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as int?,
      onlyUnassigned: null == onlyUnassigned
          ? _value.onlyUnassigned
          : onlyUnassigned // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ApplyLocationFilterImpl implements _ApplyLocationFilter {
  const _$ApplyLocationFilterImpl(
      {required this.rackId,
      required this.shelfId,
      required this.locationId,
      this.onlyUnassigned = false});

  @override
  final int? rackId;
  @override
  final int? shelfId;
  @override
  final int? locationId;
  @override
  @JsonKey()
  final bool onlyUnassigned;

  @override
  String toString() {
    return 'ProductLookupEvent.applyLocationFilter(rackId: $rackId, shelfId: $shelfId, locationId: $locationId, onlyUnassigned: $onlyUnassigned)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplyLocationFilterImpl &&
            (identical(other.rackId, rackId) || other.rackId == rackId) &&
            (identical(other.shelfId, shelfId) || other.shelfId == shelfId) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.onlyUnassigned, onlyUnassigned) ||
                other.onlyUnassigned == onlyUnassigned));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, rackId, shelfId, locationId, onlyUnassigned);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplyLocationFilterImplCopyWith<_$ApplyLocationFilterImpl> get copyWith =>
      __$$ApplyLocationFilterImplCopyWithImpl<_$ApplyLocationFilterImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
  }) {
    return applyLocationFilter(rackId, shelfId, locationId, onlyUnassigned);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
  }) {
    return applyLocationFilter?.call(
        rackId, shelfId, locationId, onlyUnassigned);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    required TResult orElse(),
  }) {
    if (applyLocationFilter != null) {
      return applyLocationFilter(rackId, shelfId, locationId, onlyUnassigned);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Fetch value) fetch,
    required TResult Function(_Search value) search,
    required TResult Function(_ApplyLocationFilter value) applyLocationFilter,
    required TResult Function(_ApplyFilter value) applyFilter,
  }) {
    return applyLocationFilter(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_Search value)? search,
    TResult? Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult? Function(_ApplyFilter value)? applyFilter,
  }) {
    return applyLocationFilter?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_Search value)? search,
    TResult Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult Function(_ApplyFilter value)? applyFilter,
    required TResult orElse(),
  }) {
    if (applyLocationFilter != null) {
      return applyLocationFilter(this);
    }
    return orElse();
  }
}

abstract class _ApplyLocationFilter implements ProductLookupEvent {
  const factory _ApplyLocationFilter(
      {required final int? rackId,
      required final int? shelfId,
      required final int? locationId,
      final bool onlyUnassigned}) = _$ApplyLocationFilterImpl;

  int? get rackId;
  int? get shelfId;
  int? get locationId;
  bool get onlyUnassigned;
  @JsonKey(ignore: true)
  _$$ApplyLocationFilterImplCopyWith<_$ApplyLocationFilterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ApplyFilterImplCopyWith<$Res> {
  factory _$$ApplyFilterImplCopyWith(
          _$ApplyFilterImpl value, $Res Function(_$ApplyFilterImpl) then) =
      __$$ApplyFilterImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? rackId, int? shelfId, int? locationId, String keyword});
}

/// @nodoc
class __$$ApplyFilterImplCopyWithImpl<$Res>
    extends _$ProductLookupEventCopyWithImpl<$Res, _$ApplyFilterImpl>
    implements _$$ApplyFilterImplCopyWith<$Res> {
  __$$ApplyFilterImplCopyWithImpl(
      _$ApplyFilterImpl _value, $Res Function(_$ApplyFilterImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rackId = freezed,
    Object? shelfId = freezed,
    Object? locationId = freezed,
    Object? keyword = null,
  }) {
    return _then(_$ApplyFilterImpl(
      rackId: freezed == rackId
          ? _value.rackId
          : rackId // ignore: cast_nullable_to_non_nullable
              as int?,
      shelfId: freezed == shelfId
          ? _value.shelfId
          : shelfId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as int?,
      keyword: null == keyword
          ? _value.keyword
          : keyword // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ApplyFilterImpl implements _ApplyFilter {
  const _$ApplyFilterImpl(
      {required this.rackId,
      required this.shelfId,
      required this.locationId,
      required this.keyword});

  @override
  final int? rackId;
  @override
  final int? shelfId;
  @override
  final int? locationId;
  @override
  final String keyword;

  @override
  String toString() {
    return 'ProductLookupEvent.applyFilter(rackId: $rackId, shelfId: $shelfId, locationId: $locationId, keyword: $keyword)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplyFilterImpl &&
            (identical(other.rackId, rackId) || other.rackId == rackId) &&
            (identical(other.shelfId, shelfId) || other.shelfId == shelfId) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.keyword, keyword) || other.keyword == keyword));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, rackId, shelfId, locationId, keyword);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplyFilterImplCopyWith<_$ApplyFilterImpl> get copyWith =>
      __$$ApplyFilterImplCopyWithImpl<_$ApplyFilterImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
  }) {
    return applyFilter(rackId, shelfId, locationId, keyword);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
  }) {
    return applyFilter?.call(rackId, shelfId, locationId, keyword);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    required TResult orElse(),
  }) {
    if (applyFilter != null) {
      return applyFilter(rackId, shelfId, locationId, keyword);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Fetch value) fetch,
    required TResult Function(_Search value) search,
    required TResult Function(_ApplyLocationFilter value) applyLocationFilter,
    required TResult Function(_ApplyFilter value) applyFilter,
  }) {
    return applyFilter(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_Search value)? search,
    TResult? Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult? Function(_ApplyFilter value)? applyFilter,
  }) {
    return applyFilter?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_Search value)? search,
    TResult Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult Function(_ApplyFilter value)? applyFilter,
    required TResult orElse(),
  }) {
    if (applyFilter != null) {
      return applyFilter(this);
    }
    return orElse();
  }
}

abstract class _ApplyFilter implements ProductLookupEvent {
  const factory _ApplyFilter(
      {required final int? rackId,
      required final int? shelfId,
      required final int? locationId,
      required final String keyword}) = _$ApplyFilterImpl;

  int? get rackId;
  int? get shelfId;
  int? get locationId;
  String get keyword;
  @JsonKey(ignore: true)
  _$$ApplyFilterImplCopyWith<_$ApplyFilterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
