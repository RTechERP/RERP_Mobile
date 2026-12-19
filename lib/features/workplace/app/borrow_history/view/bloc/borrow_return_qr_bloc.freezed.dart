// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'borrow_return_qr_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$BorrowReturnQrEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<int> historyIds) load,
    required TResult Function(int itemId) selectItem,
    required TResult Function(int itemId, String code) scanQr,
    required TResult Function() submit,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<int> historyIds)? load,
    TResult? Function(int itemId)? selectItem,
    TResult? Function(int itemId, String code)? scanQr,
    TResult? Function()? submit,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<int> historyIds)? load,
    TResult Function(int itemId)? selectItem,
    TResult Function(int itemId, String code)? scanQr,
    TResult Function()? submit,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Load value) load,
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_Submit value) submit,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Load value)? load,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_Submit value)? submit,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Load value)? load,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_Submit value)? submit,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BorrowReturnQrEventCopyWith<$Res> {
  factory $BorrowReturnQrEventCopyWith(
          BorrowReturnQrEvent value, $Res Function(BorrowReturnQrEvent) then) =
      _$BorrowReturnQrEventCopyWithImpl<$Res, BorrowReturnQrEvent>;
}

/// @nodoc
class _$BorrowReturnQrEventCopyWithImpl<$Res, $Val extends BorrowReturnQrEvent>
    implements $BorrowReturnQrEventCopyWith<$Res> {
  _$BorrowReturnQrEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$LoadImplCopyWith<$Res> {
  factory _$$LoadImplCopyWith(
          _$LoadImpl value, $Res Function(_$LoadImpl) then) =
      __$$LoadImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<int> historyIds});
}

/// @nodoc
class __$$LoadImplCopyWithImpl<$Res>
    extends _$BorrowReturnQrEventCopyWithImpl<$Res, _$LoadImpl>
    implements _$$LoadImplCopyWith<$Res> {
  __$$LoadImplCopyWithImpl(_$LoadImpl _value, $Res Function(_$LoadImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? historyIds = null,
  }) {
    return _then(_$LoadImpl(
      historyIds: null == historyIds
          ? _value._historyIds
          : historyIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ));
  }
}

/// @nodoc

class _$LoadImpl implements _Load {
  const _$LoadImpl({required final List<int> historyIds})
      : _historyIds = historyIds;

  final List<int> _historyIds;
  @override
  List<int> get historyIds {
    if (_historyIds is EqualUnmodifiableListView) return _historyIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_historyIds);
  }

  @override
  String toString() {
    return 'BorrowReturnQrEvent.load(historyIds: $historyIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadImpl &&
            const DeepCollectionEquality()
                .equals(other._historyIds, _historyIds));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_historyIds));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadImplCopyWith<_$LoadImpl> get copyWith =>
      __$$LoadImplCopyWithImpl<_$LoadImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<int> historyIds) load,
    required TResult Function(int itemId) selectItem,
    required TResult Function(int itemId, String code) scanQr,
    required TResult Function() submit,
  }) {
    return load(historyIds);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<int> historyIds)? load,
    TResult? Function(int itemId)? selectItem,
    TResult? Function(int itemId, String code)? scanQr,
    TResult? Function()? submit,
  }) {
    return load?.call(historyIds);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<int> historyIds)? load,
    TResult Function(int itemId)? selectItem,
    TResult Function(int itemId, String code)? scanQr,
    TResult Function()? submit,
    required TResult orElse(),
  }) {
    if (load != null) {
      return load(historyIds);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Load value) load,
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_Submit value) submit,
  }) {
    return load(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Load value)? load,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_Submit value)? submit,
  }) {
    return load?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Load value)? load,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_Submit value)? submit,
    required TResult orElse(),
  }) {
    if (load != null) {
      return load(this);
    }
    return orElse();
  }
}

abstract class _Load implements BorrowReturnQrEvent {
  const factory _Load({required final List<int> historyIds}) = _$LoadImpl;

  List<int> get historyIds;
  @JsonKey(ignore: true)
  _$$LoadImplCopyWith<_$LoadImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectItemImplCopyWith<$Res> {
  factory _$$SelectItemImplCopyWith(
          _$SelectItemImpl value, $Res Function(_$SelectItemImpl) then) =
      __$$SelectItemImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int itemId});
}

/// @nodoc
class __$$SelectItemImplCopyWithImpl<$Res>
    extends _$BorrowReturnQrEventCopyWithImpl<$Res, _$SelectItemImpl>
    implements _$$SelectItemImplCopyWith<$Res> {
  __$$SelectItemImplCopyWithImpl(
      _$SelectItemImpl _value, $Res Function(_$SelectItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
  }) {
    return _then(_$SelectItemImpl(
      null == itemId
          ? _value.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$SelectItemImpl implements _SelectItem {
  const _$SelectItemImpl(this.itemId);

  @override
  final int itemId;

  @override
  String toString() {
    return 'BorrowReturnQrEvent.selectItem(itemId: $itemId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectItemImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, itemId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectItemImplCopyWith<_$SelectItemImpl> get copyWith =>
      __$$SelectItemImplCopyWithImpl<_$SelectItemImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<int> historyIds) load,
    required TResult Function(int itemId) selectItem,
    required TResult Function(int itemId, String code) scanQr,
    required TResult Function() submit,
  }) {
    return selectItem(itemId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<int> historyIds)? load,
    TResult? Function(int itemId)? selectItem,
    TResult? Function(int itemId, String code)? scanQr,
    TResult? Function()? submit,
  }) {
    return selectItem?.call(itemId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<int> historyIds)? load,
    TResult Function(int itemId)? selectItem,
    TResult Function(int itemId, String code)? scanQr,
    TResult Function()? submit,
    required TResult orElse(),
  }) {
    if (selectItem != null) {
      return selectItem(itemId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Load value) load,
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_Submit value) submit,
  }) {
    return selectItem(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Load value)? load,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_Submit value)? submit,
  }) {
    return selectItem?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Load value)? load,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_Submit value)? submit,
    required TResult orElse(),
  }) {
    if (selectItem != null) {
      return selectItem(this);
    }
    return orElse();
  }
}

abstract class _SelectItem implements BorrowReturnQrEvent {
  const factory _SelectItem(final int itemId) = _$SelectItemImpl;

  int get itemId;
  @JsonKey(ignore: true)
  _$$SelectItemImplCopyWith<_$SelectItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ScanQrImplCopyWith<$Res> {
  factory _$$ScanQrImplCopyWith(
          _$ScanQrImpl value, $Res Function(_$ScanQrImpl) then) =
      __$$ScanQrImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int itemId, String code});
}

/// @nodoc
class __$$ScanQrImplCopyWithImpl<$Res>
    extends _$BorrowReturnQrEventCopyWithImpl<$Res, _$ScanQrImpl>
    implements _$$ScanQrImplCopyWith<$Res> {
  __$$ScanQrImplCopyWithImpl(
      _$ScanQrImpl _value, $Res Function(_$ScanQrImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? code = null,
  }) {
    return _then(_$ScanQrImpl(
      itemId: null == itemId
          ? _value.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as int,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ScanQrImpl implements _ScanQr {
  const _$ScanQrImpl({required this.itemId, required this.code});

  @override
  final int itemId;
  @override
  final String code;

  @override
  String toString() {
    return 'BorrowReturnQrEvent.scanQr(itemId: $itemId, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScanQrImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, itemId, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ScanQrImplCopyWith<_$ScanQrImpl> get copyWith =>
      __$$ScanQrImplCopyWithImpl<_$ScanQrImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<int> historyIds) load,
    required TResult Function(int itemId) selectItem,
    required TResult Function(int itemId, String code) scanQr,
    required TResult Function() submit,
  }) {
    return scanQr(itemId, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<int> historyIds)? load,
    TResult? Function(int itemId)? selectItem,
    TResult? Function(int itemId, String code)? scanQr,
    TResult? Function()? submit,
  }) {
    return scanQr?.call(itemId, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<int> historyIds)? load,
    TResult Function(int itemId)? selectItem,
    TResult Function(int itemId, String code)? scanQr,
    TResult Function()? submit,
    required TResult orElse(),
  }) {
    if (scanQr != null) {
      return scanQr(itemId, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Load value) load,
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_Submit value) submit,
  }) {
    return scanQr(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Load value)? load,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_Submit value)? submit,
  }) {
    return scanQr?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Load value)? load,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_Submit value)? submit,
    required TResult orElse(),
  }) {
    if (scanQr != null) {
      return scanQr(this);
    }
    return orElse();
  }
}

abstract class _ScanQr implements BorrowReturnQrEvent {
  const factory _ScanQr(
      {required final int itemId, required final String code}) = _$ScanQrImpl;

  int get itemId;
  String get code;
  @JsonKey(ignore: true)
  _$$ScanQrImplCopyWith<_$ScanQrImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SubmitImplCopyWith<$Res> {
  factory _$$SubmitImplCopyWith(
          _$SubmitImpl value, $Res Function(_$SubmitImpl) then) =
      __$$SubmitImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SubmitImplCopyWithImpl<$Res>
    extends _$BorrowReturnQrEventCopyWithImpl<$Res, _$SubmitImpl>
    implements _$$SubmitImplCopyWith<$Res> {
  __$$SubmitImplCopyWithImpl(
      _$SubmitImpl _value, $Res Function(_$SubmitImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$SubmitImpl implements _Submit {
  const _$SubmitImpl();

  @override
  String toString() {
    return 'BorrowReturnQrEvent.submit()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SubmitImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<int> historyIds) load,
    required TResult Function(int itemId) selectItem,
    required TResult Function(int itemId, String code) scanQr,
    required TResult Function() submit,
  }) {
    return submit();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<int> historyIds)? load,
    TResult? Function(int itemId)? selectItem,
    TResult? Function(int itemId, String code)? scanQr,
    TResult? Function()? submit,
  }) {
    return submit?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<int> historyIds)? load,
    TResult Function(int itemId)? selectItem,
    TResult Function(int itemId, String code)? scanQr,
    TResult Function()? submit,
    required TResult orElse(),
  }) {
    if (submit != null) {
      return submit();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Load value) load,
    required TResult Function(_SelectItem value) selectItem,
    required TResult Function(_ScanQr value) scanQr,
    required TResult Function(_Submit value) submit,
  }) {
    return submit(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Load value)? load,
    TResult? Function(_SelectItem value)? selectItem,
    TResult? Function(_ScanQr value)? scanQr,
    TResult? Function(_Submit value)? submit,
  }) {
    return submit?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Load value)? load,
    TResult Function(_SelectItem value)? selectItem,
    TResult Function(_ScanQr value)? scanQr,
    TResult Function(_Submit value)? submit,
    required TResult orElse(),
  }) {
    if (submit != null) {
      return submit(this);
    }
    return orElse();
  }
}

abstract class _Submit implements BorrowReturnQrEvent {
  const factory _Submit() = _$SubmitImpl;
}
