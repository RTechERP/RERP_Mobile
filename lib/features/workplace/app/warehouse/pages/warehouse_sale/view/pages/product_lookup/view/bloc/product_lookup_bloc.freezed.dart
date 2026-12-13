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
mixin _$ProductLookupSaleEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(int? locationId) selectLocation,
    required TResult Function(int? locationId, int productGroupId,
            String keyword, bool includeUnassigned)
        applyFilter,
    required TResult Function(String keyword) search,
    required TResult Function() toggleIncludeUnassigned,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(int? locationId)? selectLocation,
    TResult? Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult? Function(String keyword)? search,
    TResult? Function()? toggleIncludeUnassigned,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(int? locationId)? selectLocation,
    TResult Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult Function(String keyword)? search,
    TResult Function()? toggleIncludeUnassigned,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Fetch value) fetch,
    required TResult Function(_SelectLocation value) selectLocation,
    required TResult Function(_ApplyFilter value) applyFilter,
    required TResult Function(_Search value) search,
    required TResult Function(_ToggleIncludeUnassigned value)
        toggleIncludeUnassigned,
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_SelectLocation value)? selectLocation,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_Search value)? search,
    TResult? Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_SelectLocation value)? selectLocation,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_Search value)? search,
    TResult Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductLookupSaleEventCopyWith<$Res> {
  factory $ProductLookupSaleEventCopyWith(ProductLookupSaleEvent value,
          $Res Function(ProductLookupSaleEvent) then) =
      _$ProductLookupSaleEventCopyWithImpl<$Res, ProductLookupSaleEvent>;
}

/// @nodoc
class _$ProductLookupSaleEventCopyWithImpl<$Res,
        $Val extends ProductLookupSaleEvent>
    implements $ProductLookupSaleEventCopyWith<$Res> {
  _$ProductLookupSaleEventCopyWithImpl(this._value, this._then);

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
    extends _$ProductLookupSaleEventCopyWithImpl<$Res, _$FetchImpl>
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
    return 'ProductLookupSaleEvent.fetch(resetFilter: $resetFilter)';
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
    required TResult Function(int? locationId) selectLocation,
    required TResult Function(int? locationId, int productGroupId,
            String keyword, bool includeUnassigned)
        applyFilter,
    required TResult Function(String keyword) search,
    required TResult Function() toggleIncludeUnassigned,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
  }) {
    return fetch(resetFilter);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(int? locationId)? selectLocation,
    TResult? Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult? Function(String keyword)? search,
    TResult? Function()? toggleIncludeUnassigned,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
  }) {
    return fetch?.call(resetFilter);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(int? locationId)? selectLocation,
    TResult Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult Function(String keyword)? search,
    TResult Function()? toggleIncludeUnassigned,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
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
    required TResult Function(_SelectLocation value) selectLocation,
    required TResult Function(_ApplyFilter value) applyFilter,
    required TResult Function(_Search value) search,
    required TResult Function(_ToggleIncludeUnassigned value)
        toggleIncludeUnassigned,
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
  }) {
    return fetch(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_SelectLocation value)? selectLocation,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_Search value)? search,
    TResult? Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
  }) {
    return fetch?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_SelectLocation value)? selectLocation,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_Search value)? search,
    TResult Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    required TResult orElse(),
  }) {
    if (fetch != null) {
      return fetch(this);
    }
    return orElse();
  }
}

abstract class _Fetch implements ProductLookupSaleEvent {
  const factory _Fetch({final bool resetFilter}) = _$FetchImpl;

  bool get resetFilter;
  @JsonKey(ignore: true)
  _$$FetchImplCopyWith<_$FetchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectLocationImplCopyWith<$Res> {
  factory _$$SelectLocationImplCopyWith(_$SelectLocationImpl value,
          $Res Function(_$SelectLocationImpl) then) =
      __$$SelectLocationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? locationId});
}

/// @nodoc
class __$$SelectLocationImplCopyWithImpl<$Res>
    extends _$ProductLookupSaleEventCopyWithImpl<$Res, _$SelectLocationImpl>
    implements _$$SelectLocationImplCopyWith<$Res> {
  __$$SelectLocationImplCopyWithImpl(
      _$SelectLocationImpl _value, $Res Function(_$SelectLocationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locationId = freezed,
  }) {
    return _then(_$SelectLocationImpl(
      freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$SelectLocationImpl implements _SelectLocation {
  const _$SelectLocationImpl(this.locationId);

  @override
  final int? locationId;

  @override
  String toString() {
    return 'ProductLookupSaleEvent.selectLocation(locationId: $locationId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectLocationImpl &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, locationId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectLocationImplCopyWith<_$SelectLocationImpl> get copyWith =>
      __$$SelectLocationImplCopyWithImpl<_$SelectLocationImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(int? locationId) selectLocation,
    required TResult Function(int? locationId, int productGroupId,
            String keyword, bool includeUnassigned)
        applyFilter,
    required TResult Function(String keyword) search,
    required TResult Function() toggleIncludeUnassigned,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
  }) {
    return selectLocation(locationId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(int? locationId)? selectLocation,
    TResult? Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult? Function(String keyword)? search,
    TResult? Function()? toggleIncludeUnassigned,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
  }) {
    return selectLocation?.call(locationId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(int? locationId)? selectLocation,
    TResult Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult Function(String keyword)? search,
    TResult Function()? toggleIncludeUnassigned,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    required TResult orElse(),
  }) {
    if (selectLocation != null) {
      return selectLocation(locationId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Fetch value) fetch,
    required TResult Function(_SelectLocation value) selectLocation,
    required TResult Function(_ApplyFilter value) applyFilter,
    required TResult Function(_Search value) search,
    required TResult Function(_ToggleIncludeUnassigned value)
        toggleIncludeUnassigned,
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
  }) {
    return selectLocation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_SelectLocation value)? selectLocation,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_Search value)? search,
    TResult? Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
  }) {
    return selectLocation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_SelectLocation value)? selectLocation,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_Search value)? search,
    TResult Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    required TResult orElse(),
  }) {
    if (selectLocation != null) {
      return selectLocation(this);
    }
    return orElse();
  }
}

abstract class _SelectLocation implements ProductLookupSaleEvent {
  const factory _SelectLocation(final int? locationId) = _$SelectLocationImpl;

  int? get locationId;
  @JsonKey(ignore: true)
  _$$SelectLocationImplCopyWith<_$SelectLocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ApplyFilterImplCopyWith<$Res> {
  factory _$$ApplyFilterImplCopyWith(
          _$ApplyFilterImpl value, $Res Function(_$ApplyFilterImpl) then) =
      __$$ApplyFilterImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {int? locationId,
      int productGroupId,
      String keyword,
      bool includeUnassigned});
}

/// @nodoc
class __$$ApplyFilterImplCopyWithImpl<$Res>
    extends _$ProductLookupSaleEventCopyWithImpl<$Res, _$ApplyFilterImpl>
    implements _$$ApplyFilterImplCopyWith<$Res> {
  __$$ApplyFilterImplCopyWithImpl(
      _$ApplyFilterImpl _value, $Res Function(_$ApplyFilterImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locationId = freezed,
    Object? productGroupId = null,
    Object? keyword = null,
    Object? includeUnassigned = null,
  }) {
    return _then(_$ApplyFilterImpl(
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupId: null == productGroupId
          ? _value.productGroupId
          : productGroupId // ignore: cast_nullable_to_non_nullable
              as int,
      keyword: null == keyword
          ? _value.keyword
          : keyword // ignore: cast_nullable_to_non_nullable
              as String,
      includeUnassigned: null == includeUnassigned
          ? _value.includeUnassigned
          : includeUnassigned // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ApplyFilterImpl implements _ApplyFilter {
  const _$ApplyFilterImpl(
      {required this.locationId,
      required this.productGroupId,
      required this.keyword,
      required this.includeUnassigned});

  @override
  final int? locationId;
  @override
  final int productGroupId;
  @override
  final String keyword;
  @override
  final bool includeUnassigned;

  @override
  String toString() {
    return 'ProductLookupSaleEvent.applyFilter(locationId: $locationId, productGroupId: $productGroupId, keyword: $keyword, includeUnassigned: $includeUnassigned)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplyFilterImpl &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.productGroupId, productGroupId) ||
                other.productGroupId == productGroupId) &&
            (identical(other.keyword, keyword) || other.keyword == keyword) &&
            (identical(other.includeUnassigned, includeUnassigned) ||
                other.includeUnassigned == includeUnassigned));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, locationId, productGroupId, keyword, includeUnassigned);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplyFilterImplCopyWith<_$ApplyFilterImpl> get copyWith =>
      __$$ApplyFilterImplCopyWithImpl<_$ApplyFilterImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(int? locationId) selectLocation,
    required TResult Function(int? locationId, int productGroupId,
            String keyword, bool includeUnassigned)
        applyFilter,
    required TResult Function(String keyword) search,
    required TResult Function() toggleIncludeUnassigned,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
  }) {
    return applyFilter(locationId, productGroupId, keyword, includeUnassigned);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(int? locationId)? selectLocation,
    TResult? Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult? Function(String keyword)? search,
    TResult? Function()? toggleIncludeUnassigned,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
  }) {
    return applyFilter?.call(
        locationId, productGroupId, keyword, includeUnassigned);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(int? locationId)? selectLocation,
    TResult Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult Function(String keyword)? search,
    TResult Function()? toggleIncludeUnassigned,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    required TResult orElse(),
  }) {
    if (applyFilter != null) {
      return applyFilter(
          locationId, productGroupId, keyword, includeUnassigned);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Fetch value) fetch,
    required TResult Function(_SelectLocation value) selectLocation,
    required TResult Function(_ApplyFilter value) applyFilter,
    required TResult Function(_Search value) search,
    required TResult Function(_ToggleIncludeUnassigned value)
        toggleIncludeUnassigned,
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
  }) {
    return applyFilter(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_SelectLocation value)? selectLocation,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_Search value)? search,
    TResult? Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
  }) {
    return applyFilter?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_SelectLocation value)? selectLocation,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_Search value)? search,
    TResult Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    required TResult orElse(),
  }) {
    if (applyFilter != null) {
      return applyFilter(this);
    }
    return orElse();
  }
}

abstract class _ApplyFilter implements ProductLookupSaleEvent {
  const factory _ApplyFilter(
      {required final int? locationId,
      required final int productGroupId,
      required final String keyword,
      required final bool includeUnassigned}) = _$ApplyFilterImpl;

  int? get locationId;
  int get productGroupId;
  String get keyword;
  bool get includeUnassigned;
  @JsonKey(ignore: true)
  _$$ApplyFilterImplCopyWith<_$ApplyFilterImpl> get copyWith =>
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
    extends _$ProductLookupSaleEventCopyWithImpl<$Res, _$SearchImpl>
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
    return 'ProductLookupSaleEvent.search(keyword: $keyword)';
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
    required TResult Function(int? locationId) selectLocation,
    required TResult Function(int? locationId, int productGroupId,
            String keyword, bool includeUnassigned)
        applyFilter,
    required TResult Function(String keyword) search,
    required TResult Function() toggleIncludeUnassigned,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
  }) {
    return search(keyword);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(int? locationId)? selectLocation,
    TResult? Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult? Function(String keyword)? search,
    TResult? Function()? toggleIncludeUnassigned,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
  }) {
    return search?.call(keyword);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(int? locationId)? selectLocation,
    TResult Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult Function(String keyword)? search,
    TResult Function()? toggleIncludeUnassigned,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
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
    required TResult Function(_SelectLocation value) selectLocation,
    required TResult Function(_ApplyFilter value) applyFilter,
    required TResult Function(_Search value) search,
    required TResult Function(_ToggleIncludeUnassigned value)
        toggleIncludeUnassigned,
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
  }) {
    return search(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_SelectLocation value)? selectLocation,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_Search value)? search,
    TResult? Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
  }) {
    return search?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_SelectLocation value)? selectLocation,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_Search value)? search,
    TResult Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    required TResult orElse(),
  }) {
    if (search != null) {
      return search(this);
    }
    return orElse();
  }
}

abstract class _Search implements ProductLookupSaleEvent {
  const factory _Search(final String keyword) = _$SearchImpl;

  String get keyword;
  @JsonKey(ignore: true)
  _$$SearchImplCopyWith<_$SearchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToggleIncludeUnassignedImplCopyWith<$Res> {
  factory _$$ToggleIncludeUnassignedImplCopyWith(
          _$ToggleIncludeUnassignedImpl value,
          $Res Function(_$ToggleIncludeUnassignedImpl) then) =
      __$$ToggleIncludeUnassignedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ToggleIncludeUnassignedImplCopyWithImpl<$Res>
    extends _$ProductLookupSaleEventCopyWithImpl<$Res,
        _$ToggleIncludeUnassignedImpl>
    implements _$$ToggleIncludeUnassignedImplCopyWith<$Res> {
  __$$ToggleIncludeUnassignedImplCopyWithImpl(
      _$ToggleIncludeUnassignedImpl _value,
      $Res Function(_$ToggleIncludeUnassignedImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ToggleIncludeUnassignedImpl implements _ToggleIncludeUnassigned {
  const _$ToggleIncludeUnassignedImpl();

  @override
  String toString() {
    return 'ProductLookupSaleEvent.toggleIncludeUnassigned()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToggleIncludeUnassignedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool resetFilter) fetch,
    required TResult Function(int? locationId) selectLocation,
    required TResult Function(int? locationId, int productGroupId,
            String keyword, bool includeUnassigned)
        applyFilter,
    required TResult Function(String keyword) search,
    required TResult Function() toggleIncludeUnassigned,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
  }) {
    return toggleIncludeUnassigned();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(int? locationId)? selectLocation,
    TResult? Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult? Function(String keyword)? search,
    TResult? Function()? toggleIncludeUnassigned,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
  }) {
    return toggleIncludeUnassigned?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(int? locationId)? selectLocation,
    TResult Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult Function(String keyword)? search,
    TResult Function()? toggleIncludeUnassigned,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
    required TResult orElse(),
  }) {
    if (toggleIncludeUnassigned != null) {
      return toggleIncludeUnassigned();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Fetch value) fetch,
    required TResult Function(_SelectLocation value) selectLocation,
    required TResult Function(_ApplyFilter value) applyFilter,
    required TResult Function(_Search value) search,
    required TResult Function(_ToggleIncludeUnassigned value)
        toggleIncludeUnassigned,
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
  }) {
    return toggleIncludeUnassigned(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_SelectLocation value)? selectLocation,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_Search value)? search,
    TResult? Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
  }) {
    return toggleIncludeUnassigned?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_SelectLocation value)? selectLocation,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_Search value)? search,
    TResult Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    required TResult orElse(),
  }) {
    if (toggleIncludeUnassigned != null) {
      return toggleIncludeUnassigned(this);
    }
    return orElse();
  }
}

abstract class _ToggleIncludeUnassigned implements ProductLookupSaleEvent {
  const factory _ToggleIncludeUnassigned() = _$ToggleIncludeUnassignedImpl;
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
    extends _$ProductLookupSaleEventCopyWithImpl<$Res, _$ScanQrImpl>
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
    return 'ProductLookupSaleEvent.scanQr(code: $code)';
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
    required TResult Function(int? locationId) selectLocation,
    required TResult Function(int? locationId, int productGroupId,
            String keyword, bool includeUnassigned)
        applyFilter,
    required TResult Function(String keyword) search,
    required TResult Function() toggleIncludeUnassigned,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
  }) {
    return scanQr(code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(int? locationId)? selectLocation,
    TResult? Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult? Function(String keyword)? search,
    TResult? Function()? toggleIncludeUnassigned,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
  }) {
    return scanQr?.call(code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(int? locationId)? selectLocation,
    TResult Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult Function(String keyword)? search,
    TResult Function()? toggleIncludeUnassigned,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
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
    required TResult Function(_SelectLocation value) selectLocation,
    required TResult Function(_ApplyFilter value) applyFilter,
    required TResult Function(_Search value) search,
    required TResult Function(_ToggleIncludeUnassigned value)
        toggleIncludeUnassigned,
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
  }) {
    return scanQr(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_SelectLocation value)? selectLocation,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_Search value)? search,
    TResult? Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
  }) {
    return scanQr?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_SelectLocation value)? selectLocation,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_Search value)? search,
    TResult Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    required TResult orElse(),
  }) {
    if (scanQr != null) {
      return scanQr(this);
    }
    return orElse();
  }
}

abstract class _ScanQr implements ProductLookupSaleEvent {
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
    extends _$ProductLookupSaleEventCopyWithImpl<$Res, _$ClearScanMessageImpl>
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
    return 'ProductLookupSaleEvent.clearScanMessage()';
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
    required TResult Function(int? locationId) selectLocation,
    required TResult Function(int? locationId, int productGroupId,
            String keyword, bool includeUnassigned)
        applyFilter,
    required TResult Function(String keyword) search,
    required TResult Function() toggleIncludeUnassigned,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
  }) {
    return clearScanMessage();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(int? locationId)? selectLocation,
    TResult? Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult? Function(String keyword)? search,
    TResult? Function()? toggleIncludeUnassigned,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
  }) {
    return clearScanMessage?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(int? locationId)? selectLocation,
    TResult Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult Function(String keyword)? search,
    TResult Function()? toggleIncludeUnassigned,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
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
    required TResult Function(_SelectLocation value) selectLocation,
    required TResult Function(_ApplyFilter value) applyFilter,
    required TResult Function(_Search value) search,
    required TResult Function(_ToggleIncludeUnassigned value)
        toggleIncludeUnassigned,
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
  }) {
    return clearScanMessage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_SelectLocation value)? selectLocation,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_Search value)? search,
    TResult? Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
  }) {
    return clearScanMessage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_SelectLocation value)? selectLocation,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_Search value)? search,
    TResult Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    required TResult orElse(),
  }) {
    if (clearScanMessage != null) {
      return clearScanMessage(this);
    }
    return orElse();
  }
}

abstract class _ClearScanMessage implements ProductLookupSaleEvent {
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
    extends _$ProductLookupSaleEventCopyWithImpl<$Res, _$ClearDrawerSearchImpl>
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
    return 'ProductLookupSaleEvent.clearDrawerSearch()';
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
    required TResult Function(int? locationId) selectLocation,
    required TResult Function(int? locationId, int productGroupId,
            String keyword, bool includeUnassigned)
        applyFilter,
    required TResult Function(String keyword) search,
    required TResult Function() toggleIncludeUnassigned,
    required TResult Function(String code) scanQr,
    required TResult Function() clearScanMessage,
    required TResult Function() clearDrawerSearch,
  }) {
    return clearDrawerSearch();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool resetFilter)? fetch,
    TResult? Function(int? locationId)? selectLocation,
    TResult? Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult? Function(String keyword)? search,
    TResult? Function()? toggleIncludeUnassigned,
    TResult? Function(String code)? scanQr,
    TResult? Function()? clearScanMessage,
    TResult? Function()? clearDrawerSearch,
  }) {
    return clearDrawerSearch?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool resetFilter)? fetch,
    TResult Function(int? locationId)? selectLocation,
    TResult Function(int? locationId, int productGroupId, String keyword,
            bool includeUnassigned)?
        applyFilter,
    TResult Function(String keyword)? search,
    TResult Function()? toggleIncludeUnassigned,
    TResult Function(String code)? scanQr,
    TResult Function()? clearScanMessage,
    TResult Function()? clearDrawerSearch,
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
    required TResult Function(_SelectLocation value) selectLocation,
    required TResult Function(_ApplyFilter value) applyFilter,
    required TResult Function(_Search value) search,
    required TResult Function(_ToggleIncludeUnassigned value)
        toggleIncludeUnassigned,
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_ClearScanMessage value) clearScanMessage,
    required TResult Function(_ClearDrawerSearch value) clearDrawerSearch,
  }) {
    return clearDrawerSearch(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Fetch value)? fetch,
    TResult? Function(_SelectLocation value)? selectLocation,
    TResult? Function(_ApplyFilter value)? applyFilter,
    TResult? Function(_Search value)? search,
    TResult? Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_ClearScanMessage value)? clearScanMessage,
    TResult? Function(_ClearDrawerSearch value)? clearDrawerSearch,
  }) {
    return clearDrawerSearch?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Fetch value)? fetch,
    TResult Function(_SelectLocation value)? selectLocation,
    TResult Function(_ApplyFilter value)? applyFilter,
    TResult Function(_Search value)? search,
    TResult Function(_ToggleIncludeUnassigned value)? toggleIncludeUnassigned,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_ClearScanMessage value)? clearScanMessage,
    TResult Function(_ClearDrawerSearch value)? clearDrawerSearch,
    required TResult orElse(),
  }) {
    if (clearDrawerSearch != null) {
      return clearDrawerSearch(this);
    }
    return orElse();
  }
}

abstract class _ClearDrawerSearch implements ProductLookupSaleEvent {
  const factory _ClearDrawerSearch() = _$ClearDrawerSearchImpl;
}
