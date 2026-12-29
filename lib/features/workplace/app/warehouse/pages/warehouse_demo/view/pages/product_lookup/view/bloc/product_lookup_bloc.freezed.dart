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
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
    required TResult Function() loadTransferQr,
    required TResult Function(String qrLabel) toggleTransferQr,
    required TResult Function() selectAllTransferQr,
    required TResult Function() clearAllTransferQr,
    required TResult Function(int locationId) toggleTransferLocation,
    required TResult Function() confirmTransfer,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
    TResult? Function()? loadTransferQr,
    TResult? Function(String qrLabel)? toggleTransferQr,
    TResult? Function()? selectAllTransferQr,
    TResult? Function()? clearAllTransferQr,
    TResult? Function(int locationId)? toggleTransferLocation,
    TResult? Function()? confirmTransfer,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    TResult Function()? loadTransferQr,
    TResult Function(String qrLabel)? toggleTransferQr,
    TResult Function()? selectAllTransferQr,
    TResult Function()? clearAllTransferQr,
    TResult Function(int locationId)? toggleTransferLocation,
    TResult Function()? confirmTransfer,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Fetch value) fetch,
    required TResult Function(_Search value) search,
    required TResult Function(_ApplyLocationFilter value) applyLocationFilter,
    required TResult Function(_ApplyFilter value) applyFilter,
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
    required TResult Function(_LoadTransferQr value) loadTransferQr,
    required TResult Function(_ToggleTransferQr value) toggleTransferQr,
    required TResult Function(_SelectAllTransferQr value) selectAllTransferQr,
    required TResult Function(_ClearAllTransferQr value) clearAllTransferQr,
    required TResult Function(_ToggleTransferLocation value)
        toggleTransferLocation,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_Search value)? search,
    TResult? Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult? Function(_LoadTransferQr value)? loadTransferQr,
    TResult? Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult? Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult? Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult? Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_Search value)? search,
    TResult Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult Function(_LoadTransferQr value)? loadTransferQr,
    TResult Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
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
  @useResult
  $Res call({bool resetFilter});
}

/// @nodoc
class __$$FetchImplCopyWithImpl<$Res>
    extends _$ProductLookupEventCopyWithImpl<$Res, _$FetchImpl>
    implements _$$FetchImplCopyWith<$Res> {
  __$$FetchImplCopyWithImpl(
      _$FetchImpl _value, $Res Function(_$FetchImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? resetFilter = null,
  }) {
    return _then(_$FetchImpl(
      resetFilter: null == resetFilter
          ? _value.resetFilter
          : resetFilter // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$FetchImpl implements _Fetch {
  const _$FetchImpl({this.resetFilter = false});

  @override
  @JsonKey()
  final bool resetFilter;

  @override
  String toString() {
    return 'ProductLookupEvent.fetch(resetFilter: $resetFilter)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchImpl &&
            (identical(other.resetFilter, resetFilter) ||
                other.resetFilter == resetFilter));
  }

  @override
  int get hashCode => Object.hash(runtimeType, resetFilter);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FetchImplCopyWith<_$FetchImpl> get copyWith =>
      __$$FetchImplCopyWithImpl<_$FetchImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
    required TResult Function() loadTransferQr,
    required TResult Function(String qrLabel) toggleTransferQr,
    required TResult Function() selectAllTransferQr,
    required TResult Function() clearAllTransferQr,
    required TResult Function(int locationId) toggleTransferLocation,
    required TResult Function() confirmTransfer,
  }) {
    return fetch(resetFilter);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
    TResult? Function()? loadTransferQr,
    TResult? Function(String qrLabel)? toggleTransferQr,
    TResult? Function()? selectAllTransferQr,
    TResult? Function()? clearAllTransferQr,
    TResult? Function(int locationId)? toggleTransferLocation,
    TResult? Function()? confirmTransfer,
  }) {
    return fetch?.call(resetFilter);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    TResult Function()? loadTransferQr,
    TResult Function(String qrLabel)? toggleTransferQr,
    TResult Function()? selectAllTransferQr,
    TResult Function()? clearAllTransferQr,
    TResult Function(int locationId)? toggleTransferLocation,
    TResult Function()? confirmTransfer,
    required TResult orElse(),
  }) {
    if (fetch != null) {
      return fetch(resetFilter);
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
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
    required TResult Function(_LoadTransferQr value) loadTransferQr,
    required TResult Function(_ToggleTransferQr value) toggleTransferQr,
    required TResult Function(_SelectAllTransferQr value) selectAllTransferQr,
    required TResult Function(_ClearAllTransferQr value) clearAllTransferQr,
    required TResult Function(_ToggleTransferLocation value)
        toggleTransferLocation,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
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
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult? Function(_LoadTransferQr value)? loadTransferQr,
    TResult? Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult? Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult? Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult? Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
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
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult Function(_LoadTransferQr value)? loadTransferQr,
    TResult Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
    required TResult orElse(),
  }) {
    if (fetch != null) {
      return fetch(this);
    }
    return orElse();
  }
}

abstract class _Fetch implements ProductLookupEvent {
  const factory _Fetch({final bool resetFilter}) = _$FetchImpl;

  bool get resetFilter;
  @JsonKey(ignore: true)
  _$$FetchImplCopyWith<_$FetchImpl> get copyWith =>
      throw _privateConstructorUsedError;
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
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
    required TResult Function() loadTransferQr,
    required TResult Function(String qrLabel) toggleTransferQr,
    required TResult Function() selectAllTransferQr,
    required TResult Function() clearAllTransferQr,
    required TResult Function(int locationId) toggleTransferLocation,
    required TResult Function() confirmTransfer,
  }) {
    return search(keyword);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
    TResult? Function()? loadTransferQr,
    TResult? Function(String qrLabel)? toggleTransferQr,
    TResult? Function()? selectAllTransferQr,
    TResult? Function()? clearAllTransferQr,
    TResult? Function(int locationId)? toggleTransferLocation,
    TResult? Function()? confirmTransfer,
  }) {
    return search?.call(keyword);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    TResult Function()? loadTransferQr,
    TResult Function(String qrLabel)? toggleTransferQr,
    TResult Function()? selectAllTransferQr,
    TResult Function()? clearAllTransferQr,
    TResult Function(int locationId)? toggleTransferLocation,
    TResult Function()? confirmTransfer,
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
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
    required TResult Function(_LoadTransferQr value) loadTransferQr,
    required TResult Function(_ToggleTransferQr value) toggleTransferQr,
    required TResult Function(_SelectAllTransferQr value) selectAllTransferQr,
    required TResult Function(_ClearAllTransferQr value) clearAllTransferQr,
    required TResult Function(_ToggleTransferLocation value)
        toggleTransferLocation,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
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
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult? Function(_LoadTransferQr value)? loadTransferQr,
    TResult? Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult? Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult? Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult? Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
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
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult Function(_LoadTransferQr value)? loadTransferQr,
    TResult Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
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
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
    required TResult Function() loadTransferQr,
    required TResult Function(String qrLabel) toggleTransferQr,
    required TResult Function() selectAllTransferQr,
    required TResult Function() clearAllTransferQr,
    required TResult Function(int locationId) toggleTransferLocation,
    required TResult Function() confirmTransfer,
  }) {
    return applyLocationFilter(rackId, shelfId, locationId, onlyUnassigned);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
    TResult? Function()? loadTransferQr,
    TResult? Function(String qrLabel)? toggleTransferQr,
    TResult? Function()? selectAllTransferQr,
    TResult? Function()? clearAllTransferQr,
    TResult? Function(int locationId)? toggleTransferLocation,
    TResult? Function()? confirmTransfer,
  }) {
    return applyLocationFilter?.call(
        rackId, shelfId, locationId, onlyUnassigned);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    TResult Function()? loadTransferQr,
    TResult Function(String qrLabel)? toggleTransferQr,
    TResult Function()? selectAllTransferQr,
    TResult Function()? clearAllTransferQr,
    TResult Function(int locationId)? toggleTransferLocation,
    TResult Function()? confirmTransfer,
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
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
    required TResult Function(_LoadTransferQr value) loadTransferQr,
    required TResult Function(_ToggleTransferQr value) toggleTransferQr,
    required TResult Function(_SelectAllTransferQr value) selectAllTransferQr,
    required TResult Function(_ClearAllTransferQr value) clearAllTransferQr,
    required TResult Function(_ToggleTransferLocation value)
        toggleTransferLocation,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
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
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult? Function(_LoadTransferQr value)? loadTransferQr,
    TResult? Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult? Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult? Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult? Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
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
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult Function(_LoadTransferQr value)? loadTransferQr,
    TResult Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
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
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
    required TResult Function() loadTransferQr,
    required TResult Function(String qrLabel) toggleTransferQr,
    required TResult Function() selectAllTransferQr,
    required TResult Function() clearAllTransferQr,
    required TResult Function(int locationId) toggleTransferLocation,
    required TResult Function() confirmTransfer,
  }) {
    return applyFilter(rackId, shelfId, locationId, keyword);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
    TResult? Function()? loadTransferQr,
    TResult? Function(String qrLabel)? toggleTransferQr,
    TResult? Function()? selectAllTransferQr,
    TResult? Function()? clearAllTransferQr,
    TResult? Function(int locationId)? toggleTransferLocation,
    TResult? Function()? confirmTransfer,
  }) {
    return applyFilter?.call(rackId, shelfId, locationId, keyword);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    TResult Function()? loadTransferQr,
    TResult Function(String qrLabel)? toggleTransferQr,
    TResult Function()? selectAllTransferQr,
    TResult Function()? clearAllTransferQr,
    TResult Function(int locationId)? toggleTransferLocation,
    TResult Function()? confirmTransfer,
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
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
    required TResult Function(_LoadTransferQr value) loadTransferQr,
    required TResult Function(_ToggleTransferQr value) toggleTransferQr,
    required TResult Function(_SelectAllTransferQr value) selectAllTransferQr,
    required TResult Function(_ClearAllTransferQr value) clearAllTransferQr,
    required TResult Function(_ToggleTransferLocation value)
        toggleTransferLocation,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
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
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult? Function(_LoadTransferQr value)? loadTransferQr,
    TResult? Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult? Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult? Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult? Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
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
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult Function(_LoadTransferQr value)? loadTransferQr,
    TResult Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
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

/// @nodoc
abstract class _$$ScanQrImplCopyWith<$Res> {
  factory _$$ScanQrImplCopyWith(
          _$ScanQrImpl value, $Res Function(_$ScanQrImpl) then) =
      __$$ScanQrImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String code});
}

/// @nodoc
class __$$ScanQrImplCopyWithImpl<$Res>
    extends _$ProductLookupEventCopyWithImpl<$Res, _$ScanQrImpl>
    implements _$$ScanQrImplCopyWith<$Res> {
  __$$ScanQrImplCopyWithImpl(
      _$ScanQrImpl _value, $Res Function(_$ScanQrImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
  }) {
    return _then(_$ScanQrImpl(
      null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ScanQrImpl implements _ScanQr {
  const _$ScanQrImpl(this.code);

  @override
  final String code;

  @override
  String toString() {
    return 'ProductLookupEvent.scanQr(code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScanQrImpl &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ScanQrImplCopyWith<_$ScanQrImpl> get copyWith =>
      __$$ScanQrImplCopyWithImpl<_$ScanQrImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
    required TResult Function() loadTransferQr,
    required TResult Function(String qrLabel) toggleTransferQr,
    required TResult Function() selectAllTransferQr,
    required TResult Function() clearAllTransferQr,
    required TResult Function(int locationId) toggleTransferLocation,
    required TResult Function() confirmTransfer,
  }) {
    return scanQr(code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
    TResult? Function()? loadTransferQr,
    TResult? Function(String qrLabel)? toggleTransferQr,
    TResult? Function()? selectAllTransferQr,
    TResult? Function()? clearAllTransferQr,
    TResult? Function(int locationId)? toggleTransferLocation,
    TResult? Function()? confirmTransfer,
  }) {
    return scanQr?.call(code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    TResult Function()? loadTransferQr,
    TResult Function(String qrLabel)? toggleTransferQr,
    TResult Function()? selectAllTransferQr,
    TResult Function()? clearAllTransferQr,
    TResult Function(int locationId)? toggleTransferLocation,
    TResult Function()? confirmTransfer,
    required TResult orElse(),
  }) {
    if (scanQr != null) {
      return scanQr(code);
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
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
    required TResult Function(_LoadTransferQr value) loadTransferQr,
    required TResult Function(_ToggleTransferQr value) toggleTransferQr,
    required TResult Function(_SelectAllTransferQr value) selectAllTransferQr,
    required TResult Function(_ClearAllTransferQr value) clearAllTransferQr,
    required TResult Function(_ToggleTransferLocation value)
        toggleTransferLocation,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
  }) {
    return scanQr(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_Search value)? search,
    TResult? Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult? Function(_LoadTransferQr value)? loadTransferQr,
    TResult? Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult? Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult? Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult? Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
  }) {
    return scanQr?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_Search value)? search,
    TResult Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult Function(_LoadTransferQr value)? loadTransferQr,
    TResult Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
    required TResult orElse(),
  }) {
    if (scanQr != null) {
      return scanQr(this);
    }
    return orElse();
  }
}

abstract class _ScanQr implements ProductLookupEvent {
  const factory _ScanQr(final String code) = _$ScanQrImpl;

  String get code;
  @JsonKey(ignore: true)
  _$$ScanQrImplCopyWith<_$ScanQrImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ClearScanMessageImplCopyWith<$Res> {
  factory _$$ClearScanMessageImplCopyWith(_$ClearScanMessageImpl value,
          $Res Function(_$ClearScanMessageImpl) then) =
      __$$ClearScanMessageImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ClearScanMessageImplCopyWithImpl<$Res>
    extends _$ProductLookupEventCopyWithImpl<$Res, _$ClearScanMessageImpl>
    implements _$$ClearScanMessageImplCopyWith<$Res> {
  __$$ClearScanMessageImplCopyWithImpl(_$ClearScanMessageImpl _value,
      $Res Function(_$ClearScanMessageImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ClearScanMessageImpl implements _ClearScanMessage {
  const _$ClearScanMessageImpl();

  @override
  String toString() {
    return 'ProductLookupEvent.clearScanMessage()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ClearScanMessageImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
    required TResult Function() loadTransferQr,
    required TResult Function(String qrLabel) toggleTransferQr,
    required TResult Function() selectAllTransferQr,
    required TResult Function() clearAllTransferQr,
    required TResult Function(int locationId) toggleTransferLocation,
    required TResult Function() confirmTransfer,
  }) {
    return clearScanMessage();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
    TResult? Function()? loadTransferQr,
    TResult? Function(String qrLabel)? toggleTransferQr,
    TResult? Function()? selectAllTransferQr,
    TResult? Function()? clearAllTransferQr,
    TResult? Function(int locationId)? toggleTransferLocation,
    TResult? Function()? confirmTransfer,
  }) {
    return clearScanMessage?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    TResult Function()? loadTransferQr,
    TResult Function(String qrLabel)? toggleTransferQr,
    TResult Function()? selectAllTransferQr,
    TResult Function()? clearAllTransferQr,
    TResult Function(int locationId)? toggleTransferLocation,
    TResult Function()? confirmTransfer,
    required TResult orElse(),
  }) {
    if (clearScanMessage != null) {
      return clearScanMessage();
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
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
    required TResult Function(_LoadTransferQr value) loadTransferQr,
    required TResult Function(_ToggleTransferQr value) toggleTransferQr,
    required TResult Function(_SelectAllTransferQr value) selectAllTransferQr,
    required TResult Function(_ClearAllTransferQr value) clearAllTransferQr,
    required TResult Function(_ToggleTransferLocation value)
        toggleTransferLocation,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
  }) {
    return clearScanMessage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_Search value)? search,
    TResult? Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult? Function(_LoadTransferQr value)? loadTransferQr,
    TResult? Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult? Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult? Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult? Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
  }) {
    return clearScanMessage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_Search value)? search,
    TResult Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult Function(_LoadTransferQr value)? loadTransferQr,
    TResult Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
    required TResult orElse(),
  }) {
    if (clearScanMessage != null) {
      return clearScanMessage(this);
    }
    return orElse();
  }
}

abstract class _ClearScanMessage implements ProductLookupEvent {
  const factory _ClearScanMessage() = _$ClearScanMessageImpl;
}

/// @nodoc
abstract class _$$ClearDrawerSearchImplCopyWith<$Res> {
  factory _$$ClearDrawerSearchImplCopyWith(_$ClearDrawerSearchImpl value,
          $Res Function(_$ClearDrawerSearchImpl) then) =
      __$$ClearDrawerSearchImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ClearDrawerSearchImplCopyWithImpl<$Res>
    extends _$ProductLookupEventCopyWithImpl<$Res, _$ClearDrawerSearchImpl>
    implements _$$ClearDrawerSearchImplCopyWith<$Res> {
  __$$ClearDrawerSearchImplCopyWithImpl(_$ClearDrawerSearchImpl _value,
      $Res Function(_$ClearDrawerSearchImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ClearDrawerSearchImpl implements _ClearDrawerSearch {
  const _$ClearDrawerSearchImpl();

  @override
  String toString() {
    return 'ProductLookupEvent.clearDrawerSearch()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ClearDrawerSearchImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
    required TResult Function() loadTransferQr,
    required TResult Function(String qrLabel) toggleTransferQr,
    required TResult Function() selectAllTransferQr,
    required TResult Function() clearAllTransferQr,
    required TResult Function(int locationId) toggleTransferLocation,
    required TResult Function() confirmTransfer,
  }) {
    return clearDrawerSearch();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
    TResult? Function()? loadTransferQr,
    TResult? Function(String qrLabel)? toggleTransferQr,
    TResult? Function()? selectAllTransferQr,
    TResult? Function()? clearAllTransferQr,
    TResult? Function(int locationId)? toggleTransferLocation,
    TResult? Function()? confirmTransfer,
  }) {
    return clearDrawerSearch?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    TResult Function()? loadTransferQr,
    TResult Function(String qrLabel)? toggleTransferQr,
    TResult Function()? selectAllTransferQr,
    TResult Function()? clearAllTransferQr,
    TResult Function(int locationId)? toggleTransferLocation,
    TResult Function()? confirmTransfer,
    required TResult orElse(),
  }) {
    if (clearDrawerSearch != null) {
      return clearDrawerSearch();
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
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
    required TResult Function(_LoadTransferQr value) loadTransferQr,
    required TResult Function(_ToggleTransferQr value) toggleTransferQr,
    required TResult Function(_SelectAllTransferQr value) selectAllTransferQr,
    required TResult Function(_ClearAllTransferQr value) clearAllTransferQr,
    required TResult Function(_ToggleTransferLocation value)
        toggleTransferLocation,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
  }) {
    return clearDrawerSearch(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_Search value)? search,
    TResult? Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult? Function(_LoadTransferQr value)? loadTransferQr,
    TResult? Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult? Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult? Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult? Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
  }) {
    return clearDrawerSearch?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_Search value)? search,
    TResult Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult Function(_LoadTransferQr value)? loadTransferQr,
    TResult Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
    required TResult orElse(),
  }) {
    if (clearDrawerSearch != null) {
      return clearDrawerSearch(this);
    }
    return orElse();
  }
}

abstract class _ClearDrawerSearch implements ProductLookupEvent {
  const factory _ClearDrawerSearch() = _$ClearDrawerSearchImpl;
}

/// @nodoc
abstract class _$$LoadTransferQrImplCopyWith<$Res> {
  factory _$$LoadTransferQrImplCopyWith(_$LoadTransferQrImpl value,
          $Res Function(_$LoadTransferQrImpl) then) =
      __$$LoadTransferQrImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadTransferQrImplCopyWithImpl<$Res>
    extends _$ProductLookupEventCopyWithImpl<$Res, _$LoadTransferQrImpl>
    implements _$$LoadTransferQrImplCopyWith<$Res> {
  __$$LoadTransferQrImplCopyWithImpl(
      _$LoadTransferQrImpl _value, $Res Function(_$LoadTransferQrImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LoadTransferQrImpl implements _LoadTransferQr {
  const _$LoadTransferQrImpl();

  @override
  String toString() {
    return 'ProductLookupEvent.loadTransferQr()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadTransferQrImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
    required TResult Function() loadTransferQr,
    required TResult Function(String qrLabel) toggleTransferQr,
    required TResult Function() selectAllTransferQr,
    required TResult Function() clearAllTransferQr,
    required TResult Function(int locationId) toggleTransferLocation,
    required TResult Function() confirmTransfer,
  }) {
    return loadTransferQr();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
    TResult? Function()? loadTransferQr,
    TResult? Function(String qrLabel)? toggleTransferQr,
    TResult? Function()? selectAllTransferQr,
    TResult? Function()? clearAllTransferQr,
    TResult? Function(int locationId)? toggleTransferLocation,
    TResult? Function()? confirmTransfer,
  }) {
    return loadTransferQr?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    TResult Function()? loadTransferQr,
    TResult Function(String qrLabel)? toggleTransferQr,
    TResult Function()? selectAllTransferQr,
    TResult Function()? clearAllTransferQr,
    TResult Function(int locationId)? toggleTransferLocation,
    TResult Function()? confirmTransfer,
    required TResult orElse(),
  }) {
    if (loadTransferQr != null) {
      return loadTransferQr();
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
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
    required TResult Function(_LoadTransferQr value) loadTransferQr,
    required TResult Function(_ToggleTransferQr value) toggleTransferQr,
    required TResult Function(_SelectAllTransferQr value) selectAllTransferQr,
    required TResult Function(_ClearAllTransferQr value) clearAllTransferQr,
    required TResult Function(_ToggleTransferLocation value)
        toggleTransferLocation,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
  }) {
    return loadTransferQr(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_Search value)? search,
    TResult? Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult? Function(_LoadTransferQr value)? loadTransferQr,
    TResult? Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult? Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult? Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult? Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
  }) {
    return loadTransferQr?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_Search value)? search,
    TResult Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult Function(_LoadTransferQr value)? loadTransferQr,
    TResult Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
    required TResult orElse(),
  }) {
    if (loadTransferQr != null) {
      return loadTransferQr(this);
    }
    return orElse();
  }
}

abstract class _LoadTransferQr implements ProductLookupEvent {
  const factory _LoadTransferQr() = _$LoadTransferQrImpl;
}

/// @nodoc
abstract class _$$ToggleTransferQrImplCopyWith<$Res> {
  factory _$$ToggleTransferQrImplCopyWith(_$ToggleTransferQrImpl value,
          $Res Function(_$ToggleTransferQrImpl) then) =
      __$$ToggleTransferQrImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String qrLabel});
}

/// @nodoc
class __$$ToggleTransferQrImplCopyWithImpl<$Res>
    extends _$ProductLookupEventCopyWithImpl<$Res, _$ToggleTransferQrImpl>
    implements _$$ToggleTransferQrImplCopyWith<$Res> {
  __$$ToggleTransferQrImplCopyWithImpl(_$ToggleTransferQrImpl _value,
      $Res Function(_$ToggleTransferQrImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? qrLabel = null,
  }) {
    return _then(_$ToggleTransferQrImpl(
      null == qrLabel
          ? _value.qrLabel
          : qrLabel // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ToggleTransferQrImpl implements _ToggleTransferQr {
  const _$ToggleTransferQrImpl(this.qrLabel);

  @override
  final String qrLabel;

  @override
  String toString() {
    return 'ProductLookupEvent.toggleTransferQr(qrLabel: $qrLabel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToggleTransferQrImpl &&
            (identical(other.qrLabel, qrLabel) || other.qrLabel == qrLabel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, qrLabel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ToggleTransferQrImplCopyWith<_$ToggleTransferQrImpl> get copyWith =>
      __$$ToggleTransferQrImplCopyWithImpl<_$ToggleTransferQrImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
    required TResult Function() loadTransferQr,
    required TResult Function(String qrLabel) toggleTransferQr,
    required TResult Function() selectAllTransferQr,
    required TResult Function() clearAllTransferQr,
    required TResult Function(int locationId) toggleTransferLocation,
    required TResult Function() confirmTransfer,
  }) {
    return toggleTransferQr(qrLabel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
    TResult? Function()? loadTransferQr,
    TResult? Function(String qrLabel)? toggleTransferQr,
    TResult? Function()? selectAllTransferQr,
    TResult? Function()? clearAllTransferQr,
    TResult? Function(int locationId)? toggleTransferLocation,
    TResult? Function()? confirmTransfer,
  }) {
    return toggleTransferQr?.call(qrLabel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    TResult Function()? loadTransferQr,
    TResult Function(String qrLabel)? toggleTransferQr,
    TResult Function()? selectAllTransferQr,
    TResult Function()? clearAllTransferQr,
    TResult Function(int locationId)? toggleTransferLocation,
    TResult Function()? confirmTransfer,
    required TResult orElse(),
  }) {
    if (toggleTransferQr != null) {
      return toggleTransferQr(qrLabel);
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
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
    required TResult Function(_LoadTransferQr value) loadTransferQr,
    required TResult Function(_ToggleTransferQr value) toggleTransferQr,
    required TResult Function(_SelectAllTransferQr value) selectAllTransferQr,
    required TResult Function(_ClearAllTransferQr value) clearAllTransferQr,
    required TResult Function(_ToggleTransferLocation value)
        toggleTransferLocation,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
  }) {
    return toggleTransferQr(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_Search value)? search,
    TResult? Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult? Function(_LoadTransferQr value)? loadTransferQr,
    TResult? Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult? Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult? Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult? Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
  }) {
    return toggleTransferQr?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_Search value)? search,
    TResult Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult Function(_LoadTransferQr value)? loadTransferQr,
    TResult Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
    required TResult orElse(),
  }) {
    if (toggleTransferQr != null) {
      return toggleTransferQr(this);
    }
    return orElse();
  }
}

abstract class _ToggleTransferQr implements ProductLookupEvent {
  const factory _ToggleTransferQr(final String qrLabel) =
      _$ToggleTransferQrImpl;

  String get qrLabel;
  @JsonKey(ignore: true)
  _$$ToggleTransferQrImplCopyWith<_$ToggleTransferQrImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectAllTransferQrImplCopyWith<$Res> {
  factory _$$SelectAllTransferQrImplCopyWith(_$SelectAllTransferQrImpl value,
          $Res Function(_$SelectAllTransferQrImpl) then) =
      __$$SelectAllTransferQrImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SelectAllTransferQrImplCopyWithImpl<$Res>
    extends _$ProductLookupEventCopyWithImpl<$Res, _$SelectAllTransferQrImpl>
    implements _$$SelectAllTransferQrImplCopyWith<$Res> {
  __$$SelectAllTransferQrImplCopyWithImpl(_$SelectAllTransferQrImpl _value,
      $Res Function(_$SelectAllTransferQrImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$SelectAllTransferQrImpl implements _SelectAllTransferQr {
  const _$SelectAllTransferQrImpl();

  @override
  String toString() {
    return 'ProductLookupEvent.selectAllTransferQr()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectAllTransferQrImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
    required TResult Function() loadTransferQr,
    required TResult Function(String qrLabel) toggleTransferQr,
    required TResult Function() selectAllTransferQr,
    required TResult Function() clearAllTransferQr,
    required TResult Function(int locationId) toggleTransferLocation,
    required TResult Function() confirmTransfer,
  }) {
    return selectAllTransferQr();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
    TResult? Function()? loadTransferQr,
    TResult? Function(String qrLabel)? toggleTransferQr,
    TResult? Function()? selectAllTransferQr,
    TResult? Function()? clearAllTransferQr,
    TResult? Function(int locationId)? toggleTransferLocation,
    TResult? Function()? confirmTransfer,
  }) {
    return selectAllTransferQr?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    TResult Function()? loadTransferQr,
    TResult Function(String qrLabel)? toggleTransferQr,
    TResult Function()? selectAllTransferQr,
    TResult Function()? clearAllTransferQr,
    TResult Function(int locationId)? toggleTransferLocation,
    TResult Function()? confirmTransfer,
    required TResult orElse(),
  }) {
    if (selectAllTransferQr != null) {
      return selectAllTransferQr();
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
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
    required TResult Function(_LoadTransferQr value) loadTransferQr,
    required TResult Function(_ToggleTransferQr value) toggleTransferQr,
    required TResult Function(_SelectAllTransferQr value) selectAllTransferQr,
    required TResult Function(_ClearAllTransferQr value) clearAllTransferQr,
    required TResult Function(_ToggleTransferLocation value)
        toggleTransferLocation,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
  }) {
    return selectAllTransferQr(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_Search value)? search,
    TResult? Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult? Function(_LoadTransferQr value)? loadTransferQr,
    TResult? Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult? Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult? Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult? Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
  }) {
    return selectAllTransferQr?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_Search value)? search,
    TResult Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult Function(_LoadTransferQr value)? loadTransferQr,
    TResult Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
    required TResult orElse(),
  }) {
    if (selectAllTransferQr != null) {
      return selectAllTransferQr(this);
    }
    return orElse();
  }
}

abstract class _SelectAllTransferQr implements ProductLookupEvent {
  const factory _SelectAllTransferQr() = _$SelectAllTransferQrImpl;
}

/// @nodoc
abstract class _$$ClearAllTransferQrImplCopyWith<$Res> {
  factory _$$ClearAllTransferQrImplCopyWith(_$ClearAllTransferQrImpl value,
          $Res Function(_$ClearAllTransferQrImpl) then) =
      __$$ClearAllTransferQrImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ClearAllTransferQrImplCopyWithImpl<$Res>
    extends _$ProductLookupEventCopyWithImpl<$Res, _$ClearAllTransferQrImpl>
    implements _$$ClearAllTransferQrImplCopyWith<$Res> {
  __$$ClearAllTransferQrImplCopyWithImpl(_$ClearAllTransferQrImpl _value,
      $Res Function(_$ClearAllTransferQrImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ClearAllTransferQrImpl implements _ClearAllTransferQr {
  const _$ClearAllTransferQrImpl();

  @override
  String toString() {
    return 'ProductLookupEvent.clearAllTransferQr()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ClearAllTransferQrImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
    required TResult Function() loadTransferQr,
    required TResult Function(String qrLabel) toggleTransferQr,
    required TResult Function() selectAllTransferQr,
    required TResult Function() clearAllTransferQr,
    required TResult Function(int locationId) toggleTransferLocation,
    required TResult Function() confirmTransfer,
  }) {
    return clearAllTransferQr();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
    TResult? Function()? loadTransferQr,
    TResult? Function(String qrLabel)? toggleTransferQr,
    TResult? Function()? selectAllTransferQr,
    TResult? Function()? clearAllTransferQr,
    TResult? Function(int locationId)? toggleTransferLocation,
    TResult? Function()? confirmTransfer,
  }) {
    return clearAllTransferQr?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    TResult Function()? loadTransferQr,
    TResult Function(String qrLabel)? toggleTransferQr,
    TResult Function()? selectAllTransferQr,
    TResult Function()? clearAllTransferQr,
    TResult Function(int locationId)? toggleTransferLocation,
    TResult Function()? confirmTransfer,
    required TResult orElse(),
  }) {
    if (clearAllTransferQr != null) {
      return clearAllTransferQr();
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
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
    required TResult Function(_LoadTransferQr value) loadTransferQr,
    required TResult Function(_ToggleTransferQr value) toggleTransferQr,
    required TResult Function(_SelectAllTransferQr value) selectAllTransferQr,
    required TResult Function(_ClearAllTransferQr value) clearAllTransferQr,
    required TResult Function(_ToggleTransferLocation value)
        toggleTransferLocation,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
  }) {
    return clearAllTransferQr(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_Search value)? search,
    TResult? Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult? Function(_LoadTransferQr value)? loadTransferQr,
    TResult? Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult? Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult? Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult? Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
  }) {
    return clearAllTransferQr?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_Search value)? search,
    TResult Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult Function(_LoadTransferQr value)? loadTransferQr,
    TResult Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
    required TResult orElse(),
  }) {
    if (clearAllTransferQr != null) {
      return clearAllTransferQr(this);
    }
    return orElse();
  }
}

abstract class _ClearAllTransferQr implements ProductLookupEvent {
  const factory _ClearAllTransferQr() = _$ClearAllTransferQrImpl;
}

/// @nodoc
abstract class _$$ToggleTransferLocationImplCopyWith<$Res> {
  factory _$$ToggleTransferLocationImplCopyWith(
          _$ToggleTransferLocationImpl value,
          $Res Function(_$ToggleTransferLocationImpl) then) =
      __$$ToggleTransferLocationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int locationId});
}

/// @nodoc
class __$$ToggleTransferLocationImplCopyWithImpl<$Res>
    extends _$ProductLookupEventCopyWithImpl<$Res, _$ToggleTransferLocationImpl>
    implements _$$ToggleTransferLocationImplCopyWith<$Res> {
  __$$ToggleTransferLocationImplCopyWithImpl(
      _$ToggleTransferLocationImpl _value,
      $Res Function(_$ToggleTransferLocationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locationId = null,
  }) {
    return _then(_$ToggleTransferLocationImpl(
      null == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ToggleTransferLocationImpl implements _ToggleTransferLocation {
  const _$ToggleTransferLocationImpl(this.locationId);

  @override
  final int locationId;

  @override
  String toString() {
    return 'ProductLookupEvent.toggleTransferLocation(locationId: $locationId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToggleTransferLocationImpl &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, locationId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ToggleTransferLocationImplCopyWith<_$ToggleTransferLocationImpl>
      get copyWith => __$$ToggleTransferLocationImplCopyWithImpl<
          _$ToggleTransferLocationImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
    required TResult Function() loadTransferQr,
    required TResult Function(String qrLabel) toggleTransferQr,
    required TResult Function() selectAllTransferQr,
    required TResult Function() clearAllTransferQr,
    required TResult Function(int locationId) toggleTransferLocation,
    required TResult Function() confirmTransfer,
  }) {
    return toggleTransferLocation(locationId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
    TResult? Function()? loadTransferQr,
    TResult? Function(String qrLabel)? toggleTransferQr,
    TResult? Function()? selectAllTransferQr,
    TResult? Function()? clearAllTransferQr,
    TResult? Function(int locationId)? toggleTransferLocation,
    TResult? Function()? confirmTransfer,
  }) {
    return toggleTransferLocation?.call(locationId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    TResult Function()? loadTransferQr,
    TResult Function(String qrLabel)? toggleTransferQr,
    TResult Function()? selectAllTransferQr,
    TResult Function()? clearAllTransferQr,
    TResult Function(int locationId)? toggleTransferLocation,
    TResult Function()? confirmTransfer,
    required TResult orElse(),
  }) {
    if (toggleTransferLocation != null) {
      return toggleTransferLocation(locationId);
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
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
    required TResult Function(_LoadTransferQr value) loadTransferQr,
    required TResult Function(_ToggleTransferQr value) toggleTransferQr,
    required TResult Function(_SelectAllTransferQr value) selectAllTransferQr,
    required TResult Function(_ClearAllTransferQr value) clearAllTransferQr,
    required TResult Function(_ToggleTransferLocation value)
        toggleTransferLocation,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
  }) {
    return toggleTransferLocation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_Search value)? search,
    TResult? Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult? Function(_LoadTransferQr value)? loadTransferQr,
    TResult? Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult? Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult? Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult? Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
  }) {
    return toggleTransferLocation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_Search value)? search,
    TResult Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult Function(_LoadTransferQr value)? loadTransferQr,
    TResult Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
    required TResult orElse(),
  }) {
    if (toggleTransferLocation != null) {
      return toggleTransferLocation(this);
    }
    return orElse();
  }
}

abstract class _ToggleTransferLocation implements ProductLookupEvent {
  const factory _ToggleTransferLocation(final int locationId) =
      _$ToggleTransferLocationImpl;

  int get locationId;
  @JsonKey(ignore: true)
  _$$ToggleTransferLocationImplCopyWith<_$ToggleTransferLocationImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ConfirmTransferImplCopyWith<$Res> {
  factory _$$ConfirmTransferImplCopyWith(_$ConfirmTransferImpl value,
          $Res Function(_$ConfirmTransferImpl) then) =
      __$$ConfirmTransferImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ConfirmTransferImplCopyWithImpl<$Res>
    extends _$ProductLookupEventCopyWithImpl<$Res, _$ConfirmTransferImpl>
    implements _$$ConfirmTransferImplCopyWith<$Res> {
  __$$ConfirmTransferImplCopyWithImpl(
      _$ConfirmTransferImpl _value, $Res Function(_$ConfirmTransferImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ConfirmTransferImpl implements _ConfirmTransfer {
  const _$ConfirmTransferImpl();

  @override
  String toString() {
    return 'ProductLookupEvent.confirmTransfer()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ConfirmTransferImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(String keyword) search,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)
        applyLocationFilter,
    required TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)
        applyFilter,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
    required TResult Function() loadTransferQr,
    required TResult Function(String qrLabel) toggleTransferQr,
    required TResult Function() selectAllTransferQr,
    required TResult Function() clearAllTransferQr,
    required TResult Function(int locationId) toggleTransferLocation,
    required TResult Function() confirmTransfer,
  }) {
    return confirmTransfer();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(String keyword)? search,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult? Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
    TResult? Function()? loadTransferQr,
    TResult? Function(String qrLabel)? toggleTransferQr,
    TResult? Function()? selectAllTransferQr,
    TResult? Function()? clearAllTransferQr,
    TResult? Function(int locationId)? toggleTransferLocation,
    TResult? Function()? confirmTransfer,
  }) {
    return confirmTransfer?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(String keyword)? search,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, bool onlyUnassigned)?
        applyLocationFilter,
    TResult Function(
            int? rackId, int? shelfId, int? locationId, String keyword)?
        applyFilter,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    TResult Function()? loadTransferQr,
    TResult Function(String qrLabel)? toggleTransferQr,
    TResult Function()? selectAllTransferQr,
    TResult Function()? clearAllTransferQr,
    TResult Function(int locationId)? toggleTransferLocation,
    TResult Function()? confirmTransfer,
    required TResult orElse(),
  }) {
    if (confirmTransfer != null) {
      return confirmTransfer();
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
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
    required TResult Function(_LoadTransferQr value) loadTransferQr,
    required TResult Function(_ToggleTransferQr value) toggleTransferQr,
    required TResult Function(_SelectAllTransferQr value) selectAllTransferQr,
    required TResult Function(_ClearAllTransferQr value) clearAllTransferQr,
    required TResult Function(_ToggleTransferLocation value)
        toggleTransferLocation,
    required TResult Function(_ConfirmTransfer value) confirmTransfer,
  }) {
    return confirmTransfer(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_Search value)? search,
    TResult? Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult? Function(_LoadTransferQr value)? loadTransferQr,
    TResult? Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult? Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult? Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult? Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult? Function(_ConfirmTransfer value)? confirmTransfer,
  }) {
    return confirmTransfer?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_Search value)? search,
    TResult Function(_ApplyLocationFilter value)? applyLocationFilter,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    TResult Function(_LoadTransferQr value)? loadTransferQr,
    TResult Function(_ToggleTransferQr value)? toggleTransferQr,
    TResult Function(_SelectAllTransferQr value)? selectAllTransferQr,
    TResult Function(_ClearAllTransferQr value)? clearAllTransferQr,
    TResult Function(_ToggleTransferLocation value)? toggleTransferLocation,
    TResult Function(_ConfirmTransfer value)? confirmTransfer,
    required TResult orElse(),
  }) {
    if (confirmTransfer != null) {
      return confirmTransfer(this);
    }
    return orElse();
  }
}

abstract class _ConfirmTransfer implements ProductLookupEvent {
  const factory _ConfirmTransfer() = _$ConfirmTransferImpl;
}
