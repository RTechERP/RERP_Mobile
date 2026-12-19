// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'borrow_return_qr_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BorrowReturnLocation _$BorrowReturnLocationFromJson(Map<String, dynamic> json) {
  return _BorrowReturnLocation.fromJson(json);
}

/// @nodoc
mixin _$BorrowReturnLocation {
  /// Id vị trí.
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Mã vị trí (vd. `K10.T4.VT5`).
  @JsonKey(name: 'LocationCode')
  String? get locationCode => throw _privateConstructorUsedError;

  /// Mã vị trí hiển thị.
  @JsonKey(name: 'LocationCodeDisplay')
  String? get locationCodeDisplay => throw _privateConstructorUsedError;

  /// Mã vị trí gốc (chưa qua xử lý chuẩn hoá).
  @JsonKey(name: 'RawLocationCode')
  String? get rawLocationCode => throw _privateConstructorUsedError;

  /// Mã E-Ink gắn tại vị trí (dùng để đối chiếu khi quét tem E-Ink).
  @JsonKey(name: 'EInkCode')
  String? get eInkCode => throw _privateConstructorUsedError;

  /// Tên vị trí.
  @JsonKey(name: 'LocationName')
  String? get locationName => throw _privateConstructorUsedError;

  /// Tên kệ.
  @JsonKey(name: 'RackName')
  String? get rackName => throw _privateConstructorUsedError;

  /// Tên giá.
  @JsonKey(name: 'ShelfName')
  String? get shelfName => throw _privateConstructorUsedError;

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BorrowReturnLocationCopyWith<BorrowReturnLocation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BorrowReturnLocationCopyWith<$Res> {
  factory $BorrowReturnLocationCopyWith(BorrowReturnLocation value,
          $Res Function(BorrowReturnLocation) then) =
      _$BorrowReturnLocationCopyWithImpl<$Res, BorrowReturnLocation>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'LocationCodeDisplay') String? locationCodeDisplay,
      @JsonKey(name: 'RawLocationCode') String? rawLocationCode,
      @JsonKey(name: 'EInkCode') String? eInkCode,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'RackName') String? rackName,
      @JsonKey(name: 'ShelfName') String? shelfName,
      @JsonKey(name: 'WarehouseID') int? warehouseId});
}

/// @nodoc
class _$BorrowReturnLocationCopyWithImpl<$Res,
        $Val extends BorrowReturnLocation>
    implements $BorrowReturnLocationCopyWith<$Res> {
  _$BorrowReturnLocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? locationCode = freezed,
    Object? locationCodeDisplay = freezed,
    Object? rawLocationCode = freezed,
    Object? eInkCode = freezed,
    Object? locationName = freezed,
    Object? rackName = freezed,
    Object? shelfName = freezed,
    Object? warehouseId = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationCodeDisplay: freezed == locationCodeDisplay
          ? _value.locationCodeDisplay
          : locationCodeDisplay // ignore: cast_nullable_to_non_nullable
              as String?,
      rawLocationCode: freezed == rawLocationCode
          ? _value.rawLocationCode
          : rawLocationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      eInkCode: freezed == eInkCode
          ? _value.eInkCode
          : eInkCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      rackName: freezed == rackName
          ? _value.rackName
          : rackName // ignore: cast_nullable_to_non_nullable
              as String?,
      shelfName: freezed == shelfName
          ? _value.shelfName
          : shelfName // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BorrowReturnLocationImplCopyWith<$Res>
    implements $BorrowReturnLocationCopyWith<$Res> {
  factory _$$BorrowReturnLocationImplCopyWith(_$BorrowReturnLocationImpl value,
          $Res Function(_$BorrowReturnLocationImpl) then) =
      __$$BorrowReturnLocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'LocationCodeDisplay') String? locationCodeDisplay,
      @JsonKey(name: 'RawLocationCode') String? rawLocationCode,
      @JsonKey(name: 'EInkCode') String? eInkCode,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'RackName') String? rackName,
      @JsonKey(name: 'ShelfName') String? shelfName,
      @JsonKey(name: 'WarehouseID') int? warehouseId});
}

/// @nodoc
class __$$BorrowReturnLocationImplCopyWithImpl<$Res>
    extends _$BorrowReturnLocationCopyWithImpl<$Res, _$BorrowReturnLocationImpl>
    implements _$$BorrowReturnLocationImplCopyWith<$Res> {
  __$$BorrowReturnLocationImplCopyWithImpl(_$BorrowReturnLocationImpl _value,
      $Res Function(_$BorrowReturnLocationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? locationCode = freezed,
    Object? locationCodeDisplay = freezed,
    Object? rawLocationCode = freezed,
    Object? eInkCode = freezed,
    Object? locationName = freezed,
    Object? rackName = freezed,
    Object? shelfName = freezed,
    Object? warehouseId = freezed,
  }) {
    return _then(_$BorrowReturnLocationImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationCodeDisplay: freezed == locationCodeDisplay
          ? _value.locationCodeDisplay
          : locationCodeDisplay // ignore: cast_nullable_to_non_nullable
              as String?,
      rawLocationCode: freezed == rawLocationCode
          ? _value.rawLocationCode
          : rawLocationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      eInkCode: freezed == eInkCode
          ? _value.eInkCode
          : eInkCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      rackName: freezed == rackName
          ? _value.rackName
          : rackName // ignore: cast_nullable_to_non_nullable
              as String?,
      shelfName: freezed == shelfName
          ? _value.shelfName
          : shelfName // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BorrowReturnLocationImpl implements _BorrowReturnLocation {
  const _$BorrowReturnLocationImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'LocationCode') this.locationCode,
      @JsonKey(name: 'LocationCodeDisplay') this.locationCodeDisplay,
      @JsonKey(name: 'RawLocationCode') this.rawLocationCode,
      @JsonKey(name: 'EInkCode') this.eInkCode,
      @JsonKey(name: 'LocationName') this.locationName,
      @JsonKey(name: 'RackName') this.rackName,
      @JsonKey(name: 'ShelfName') this.shelfName,
      @JsonKey(name: 'WarehouseID') this.warehouseId});

  factory _$BorrowReturnLocationImpl.fromJson(Map<String, dynamic> json) =>
      _$$BorrowReturnLocationImplFromJson(json);

  /// Id vị trí.
  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Mã vị trí (vd. `K10.T4.VT5`).
  @override
  @JsonKey(name: 'LocationCode')
  final String? locationCode;

  /// Mã vị trí hiển thị.
  @override
  @JsonKey(name: 'LocationCodeDisplay')
  final String? locationCodeDisplay;

  /// Mã vị trí gốc (chưa qua xử lý chuẩn hoá).
  @override
  @JsonKey(name: 'RawLocationCode')
  final String? rawLocationCode;

  /// Mã E-Ink gắn tại vị trí (dùng để đối chiếu khi quét tem E-Ink).
  @override
  @JsonKey(name: 'EInkCode')
  final String? eInkCode;

  /// Tên vị trí.
  @override
  @JsonKey(name: 'LocationName')
  final String? locationName;

  /// Tên kệ.
  @override
  @JsonKey(name: 'RackName')
  final String? rackName;

  /// Tên giá.
  @override
  @JsonKey(name: 'ShelfName')
  final String? shelfName;

  /// Id kho.
  @override
  @JsonKey(name: 'WarehouseID')
  final int? warehouseId;

  @override
  String toString() {
    return 'BorrowReturnLocation(id: $id, locationCode: $locationCode, locationCodeDisplay: $locationCodeDisplay, rawLocationCode: $rawLocationCode, eInkCode: $eInkCode, locationName: $locationName, rackName: $rackName, shelfName: $shelfName, warehouseId: $warehouseId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BorrowReturnLocationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.locationCode, locationCode) ||
                other.locationCode == locationCode) &&
            (identical(other.locationCodeDisplay, locationCodeDisplay) ||
                other.locationCodeDisplay == locationCodeDisplay) &&
            (identical(other.rawLocationCode, rawLocationCode) ||
                other.rawLocationCode == rawLocationCode) &&
            (identical(other.eInkCode, eInkCode) ||
                other.eInkCode == eInkCode) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.rackName, rackName) ||
                other.rackName == rackName) &&
            (identical(other.shelfName, shelfName) ||
                other.shelfName == shelfName) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      locationCode,
      locationCodeDisplay,
      rawLocationCode,
      eInkCode,
      locationName,
      rackName,
      shelfName,
      warehouseId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BorrowReturnLocationImplCopyWith<_$BorrowReturnLocationImpl>
      get copyWith =>
          __$$BorrowReturnLocationImplCopyWithImpl<_$BorrowReturnLocationImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BorrowReturnLocationImplToJson(
      this,
    );
  }
}

abstract class _BorrowReturnLocation implements BorrowReturnLocation {
  const factory _BorrowReturnLocation(
      {@JsonKey(name: 'ID') final int? id,
      @JsonKey(name: 'LocationCode') final String? locationCode,
      @JsonKey(name: 'LocationCodeDisplay') final String? locationCodeDisplay,
      @JsonKey(name: 'RawLocationCode') final String? rawLocationCode,
      @JsonKey(name: 'EInkCode') final String? eInkCode,
      @JsonKey(name: 'LocationName') final String? locationName,
      @JsonKey(name: 'RackName') final String? rackName,
      @JsonKey(name: 'ShelfName') final String? shelfName,
      @JsonKey(name: 'WarehouseID')
      final int? warehouseId}) = _$BorrowReturnLocationImpl;

  factory _BorrowReturnLocation.fromJson(Map<String, dynamic> json) =
      _$BorrowReturnLocationImpl.fromJson;

  @override

  /// Id vị trí.
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Mã vị trí (vd. `K10.T4.VT5`).
  @JsonKey(name: 'LocationCode')
  String? get locationCode;
  @override

  /// Mã vị trí hiển thị.
  @JsonKey(name: 'LocationCodeDisplay')
  String? get locationCodeDisplay;
  @override

  /// Mã vị trí gốc (chưa qua xử lý chuẩn hoá).
  @JsonKey(name: 'RawLocationCode')
  String? get rawLocationCode;
  @override

  /// Mã E-Ink gắn tại vị trí (dùng để đối chiếu khi quét tem E-Ink).
  @JsonKey(name: 'EInkCode')
  String? get eInkCode;
  @override

  /// Tên vị trí.
  @JsonKey(name: 'LocationName')
  String? get locationName;
  @override

  /// Tên kệ.
  @JsonKey(name: 'RackName')
  String? get rackName;
  @override

  /// Tên giá.
  @JsonKey(name: 'ShelfName')
  String? get shelfName;
  @override

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId;
  @override
  @JsonKey(ignore: true)
  _$$BorrowReturnLocationImplCopyWith<_$BorrowReturnLocationImpl>
      get copyWith => throw _privateConstructorUsedError;
}

BorrowReturnLocationVerify _$BorrowReturnLocationVerifyFromJson(
    Map<String, dynamic> json) {
  return _BorrowReturnLocationVerify.fromJson(json);
}

/// @nodoc
mixin _$BorrowReturnLocationVerify {
  /// Vị trí quét có đúng vị trí quy định hay không.
  @JsonKey(name: 'IsValid')
  bool? get isValid => throw _privateConstructorUsedError;

  /// Có cần tự gán vị trí quét cho sản phẩm hay không.
  @JsonKey(name: 'ShouldAutoAssignLocation')
  bool? get shouldAutoAssignLocation => throw _privateConstructorUsedError;

  /// Thông báo kết quả (tiếng Việt, sẵn để hiển thị).
  @JsonKey(name: 'Message')
  String? get message => throw _privateConstructorUsedError;

  /// Id vị trí đã quét.
  @JsonKey(name: 'ScannedLocationID')
  int? get scannedLocationId => throw _privateConstructorUsedError;

  /// Mã vị trí đã quét.
  @JsonKey(name: 'ScannedLocationCode')
  String? get scannedLocationCode => throw _privateConstructorUsedError;

  /// Tên vị trí đã quét.
  @JsonKey(name: 'ScannedLocationName')
  String? get scannedLocationName => throw _privateConstructorUsedError;

  /// Danh sách id vị trí quy định.
  @JsonKey(name: 'ExpectedLocationIDs')
  List<int>? get expectedLocationIds => throw _privateConstructorUsedError;

  /// Danh sách mã vị trí quy định.
  @JsonKey(name: 'ExpectedLocationCodes')
  List<String>? get expectedLocationCodes => throw _privateConstructorUsedError;

  /// Tên đầy đủ vị trí quy định.
  @JsonKey(name: 'ExpectedLocationNames')
  String? get expectedLocationNames => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BorrowReturnLocationVerifyCopyWith<BorrowReturnLocationVerify>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BorrowReturnLocationVerifyCopyWith<$Res> {
  factory $BorrowReturnLocationVerifyCopyWith(BorrowReturnLocationVerify value,
          $Res Function(BorrowReturnLocationVerify) then) =
      _$BorrowReturnLocationVerifyCopyWithImpl<$Res,
          BorrowReturnLocationVerify>;
  @useResult
  $Res call(
      {@JsonKey(name: 'IsValid') bool? isValid,
      @JsonKey(name: 'ShouldAutoAssignLocation') bool? shouldAutoAssignLocation,
      @JsonKey(name: 'Message') String? message,
      @JsonKey(name: 'ScannedLocationID') int? scannedLocationId,
      @JsonKey(name: 'ScannedLocationCode') String? scannedLocationCode,
      @JsonKey(name: 'ScannedLocationName') String? scannedLocationName,
      @JsonKey(name: 'ExpectedLocationIDs') List<int>? expectedLocationIds,
      @JsonKey(name: 'ExpectedLocationCodes')
      List<String>? expectedLocationCodes,
      @JsonKey(name: 'ExpectedLocationNames') String? expectedLocationNames});
}

/// @nodoc
class _$BorrowReturnLocationVerifyCopyWithImpl<$Res,
        $Val extends BorrowReturnLocationVerify>
    implements $BorrowReturnLocationVerifyCopyWith<$Res> {
  _$BorrowReturnLocationVerifyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isValid = freezed,
    Object? shouldAutoAssignLocation = freezed,
    Object? message = freezed,
    Object? scannedLocationId = freezed,
    Object? scannedLocationCode = freezed,
    Object? scannedLocationName = freezed,
    Object? expectedLocationIds = freezed,
    Object? expectedLocationCodes = freezed,
    Object? expectedLocationNames = freezed,
  }) {
    return _then(_value.copyWith(
      isValid: freezed == isValid
          ? _value.isValid
          : isValid // ignore: cast_nullable_to_non_nullable
              as bool?,
      shouldAutoAssignLocation: freezed == shouldAutoAssignLocation
          ? _value.shouldAutoAssignLocation
          : shouldAutoAssignLocation // ignore: cast_nullable_to_non_nullable
              as bool?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      scannedLocationId: freezed == scannedLocationId
          ? _value.scannedLocationId
          : scannedLocationId // ignore: cast_nullable_to_non_nullable
              as int?,
      scannedLocationCode: freezed == scannedLocationCode
          ? _value.scannedLocationCode
          : scannedLocationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      scannedLocationName: freezed == scannedLocationName
          ? _value.scannedLocationName
          : scannedLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      expectedLocationIds: freezed == expectedLocationIds
          ? _value.expectedLocationIds
          : expectedLocationIds // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      expectedLocationCodes: freezed == expectedLocationCodes
          ? _value.expectedLocationCodes
          : expectedLocationCodes // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      expectedLocationNames: freezed == expectedLocationNames
          ? _value.expectedLocationNames
          : expectedLocationNames // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BorrowReturnLocationVerifyImplCopyWith<$Res>
    implements $BorrowReturnLocationVerifyCopyWith<$Res> {
  factory _$$BorrowReturnLocationVerifyImplCopyWith(
          _$BorrowReturnLocationVerifyImpl value,
          $Res Function(_$BorrowReturnLocationVerifyImpl) then) =
      __$$BorrowReturnLocationVerifyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'IsValid') bool? isValid,
      @JsonKey(name: 'ShouldAutoAssignLocation') bool? shouldAutoAssignLocation,
      @JsonKey(name: 'Message') String? message,
      @JsonKey(name: 'ScannedLocationID') int? scannedLocationId,
      @JsonKey(name: 'ScannedLocationCode') String? scannedLocationCode,
      @JsonKey(name: 'ScannedLocationName') String? scannedLocationName,
      @JsonKey(name: 'ExpectedLocationIDs') List<int>? expectedLocationIds,
      @JsonKey(name: 'ExpectedLocationCodes')
      List<String>? expectedLocationCodes,
      @JsonKey(name: 'ExpectedLocationNames') String? expectedLocationNames});
}

/// @nodoc
class __$$BorrowReturnLocationVerifyImplCopyWithImpl<$Res>
    extends _$BorrowReturnLocationVerifyCopyWithImpl<$Res,
        _$BorrowReturnLocationVerifyImpl>
    implements _$$BorrowReturnLocationVerifyImplCopyWith<$Res> {
  __$$BorrowReturnLocationVerifyImplCopyWithImpl(
      _$BorrowReturnLocationVerifyImpl _value,
      $Res Function(_$BorrowReturnLocationVerifyImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isValid = freezed,
    Object? shouldAutoAssignLocation = freezed,
    Object? message = freezed,
    Object? scannedLocationId = freezed,
    Object? scannedLocationCode = freezed,
    Object? scannedLocationName = freezed,
    Object? expectedLocationIds = freezed,
    Object? expectedLocationCodes = freezed,
    Object? expectedLocationNames = freezed,
  }) {
    return _then(_$BorrowReturnLocationVerifyImpl(
      isValid: freezed == isValid
          ? _value.isValid
          : isValid // ignore: cast_nullable_to_non_nullable
              as bool?,
      shouldAutoAssignLocation: freezed == shouldAutoAssignLocation
          ? _value.shouldAutoAssignLocation
          : shouldAutoAssignLocation // ignore: cast_nullable_to_non_nullable
              as bool?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      scannedLocationId: freezed == scannedLocationId
          ? _value.scannedLocationId
          : scannedLocationId // ignore: cast_nullable_to_non_nullable
              as int?,
      scannedLocationCode: freezed == scannedLocationCode
          ? _value.scannedLocationCode
          : scannedLocationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      scannedLocationName: freezed == scannedLocationName
          ? _value.scannedLocationName
          : scannedLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      expectedLocationIds: freezed == expectedLocationIds
          ? _value._expectedLocationIds
          : expectedLocationIds // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      expectedLocationCodes: freezed == expectedLocationCodes
          ? _value._expectedLocationCodes
          : expectedLocationCodes // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      expectedLocationNames: freezed == expectedLocationNames
          ? _value.expectedLocationNames
          : expectedLocationNames // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BorrowReturnLocationVerifyImpl implements _BorrowReturnLocationVerify {
  const _$BorrowReturnLocationVerifyImpl(
      {@JsonKey(name: 'IsValid') this.isValid,
      @JsonKey(name: 'ShouldAutoAssignLocation') this.shouldAutoAssignLocation,
      @JsonKey(name: 'Message') this.message,
      @JsonKey(name: 'ScannedLocationID') this.scannedLocationId,
      @JsonKey(name: 'ScannedLocationCode') this.scannedLocationCode,
      @JsonKey(name: 'ScannedLocationName') this.scannedLocationName,
      @JsonKey(name: 'ExpectedLocationIDs')
      final List<int>? expectedLocationIds,
      @JsonKey(name: 'ExpectedLocationCodes')
      final List<String>? expectedLocationCodes,
      @JsonKey(name: 'ExpectedLocationNames') this.expectedLocationNames})
      : _expectedLocationIds = expectedLocationIds,
        _expectedLocationCodes = expectedLocationCodes;

  factory _$BorrowReturnLocationVerifyImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$BorrowReturnLocationVerifyImplFromJson(json);

  /// Vị trí quét có đúng vị trí quy định hay không.
  @override
  @JsonKey(name: 'IsValid')
  final bool? isValid;

  /// Có cần tự gán vị trí quét cho sản phẩm hay không.
  @override
  @JsonKey(name: 'ShouldAutoAssignLocation')
  final bool? shouldAutoAssignLocation;

  /// Thông báo kết quả (tiếng Việt, sẵn để hiển thị).
  @override
  @JsonKey(name: 'Message')
  final String? message;

  /// Id vị trí đã quét.
  @override
  @JsonKey(name: 'ScannedLocationID')
  final int? scannedLocationId;

  /// Mã vị trí đã quét.
  @override
  @JsonKey(name: 'ScannedLocationCode')
  final String? scannedLocationCode;

  /// Tên vị trí đã quét.
  @override
  @JsonKey(name: 'ScannedLocationName')
  final String? scannedLocationName;

  /// Danh sách id vị trí quy định.
  final List<int>? _expectedLocationIds;

  /// Danh sách id vị trí quy định.
  @override
  @JsonKey(name: 'ExpectedLocationIDs')
  List<int>? get expectedLocationIds {
    final value = _expectedLocationIds;
    if (value == null) return null;
    if (_expectedLocationIds is EqualUnmodifiableListView)
      return _expectedLocationIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Danh sách mã vị trí quy định.
  final List<String>? _expectedLocationCodes;

  /// Danh sách mã vị trí quy định.
  @override
  @JsonKey(name: 'ExpectedLocationCodes')
  List<String>? get expectedLocationCodes {
    final value = _expectedLocationCodes;
    if (value == null) return null;
    if (_expectedLocationCodes is EqualUnmodifiableListView)
      return _expectedLocationCodes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Tên đầy đủ vị trí quy định.
  @override
  @JsonKey(name: 'ExpectedLocationNames')
  final String? expectedLocationNames;

  @override
  String toString() {
    return 'BorrowReturnLocationVerify(isValid: $isValid, shouldAutoAssignLocation: $shouldAutoAssignLocation, message: $message, scannedLocationId: $scannedLocationId, scannedLocationCode: $scannedLocationCode, scannedLocationName: $scannedLocationName, expectedLocationIds: $expectedLocationIds, expectedLocationCodes: $expectedLocationCodes, expectedLocationNames: $expectedLocationNames)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BorrowReturnLocationVerifyImpl &&
            (identical(other.isValid, isValid) || other.isValid == isValid) &&
            (identical(
                    other.shouldAutoAssignLocation, shouldAutoAssignLocation) ||
                other.shouldAutoAssignLocation == shouldAutoAssignLocation) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.scannedLocationId, scannedLocationId) ||
                other.scannedLocationId == scannedLocationId) &&
            (identical(other.scannedLocationCode, scannedLocationCode) ||
                other.scannedLocationCode == scannedLocationCode) &&
            (identical(other.scannedLocationName, scannedLocationName) ||
                other.scannedLocationName == scannedLocationName) &&
            const DeepCollectionEquality()
                .equals(other._expectedLocationIds, _expectedLocationIds) &&
            const DeepCollectionEquality()
                .equals(other._expectedLocationCodes, _expectedLocationCodes) &&
            (identical(other.expectedLocationNames, expectedLocationNames) ||
                other.expectedLocationNames == expectedLocationNames));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      isValid,
      shouldAutoAssignLocation,
      message,
      scannedLocationId,
      scannedLocationCode,
      scannedLocationName,
      const DeepCollectionEquality().hash(_expectedLocationIds),
      const DeepCollectionEquality().hash(_expectedLocationCodes),
      expectedLocationNames);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BorrowReturnLocationVerifyImplCopyWith<_$BorrowReturnLocationVerifyImpl>
      get copyWith => __$$BorrowReturnLocationVerifyImplCopyWithImpl<
          _$BorrowReturnLocationVerifyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BorrowReturnLocationVerifyImplToJson(
      this,
    );
  }
}

abstract class _BorrowReturnLocationVerify
    implements BorrowReturnLocationVerify {
  const factory _BorrowReturnLocationVerify(
      {@JsonKey(name: 'IsValid') final bool? isValid,
      @JsonKey(name: 'ShouldAutoAssignLocation')
      final bool? shouldAutoAssignLocation,
      @JsonKey(name: 'Message') final String? message,
      @JsonKey(name: 'ScannedLocationID') final int? scannedLocationId,
      @JsonKey(name: 'ScannedLocationCode') final String? scannedLocationCode,
      @JsonKey(name: 'ScannedLocationName') final String? scannedLocationName,
      @JsonKey(name: 'ExpectedLocationIDs')
      final List<int>? expectedLocationIds,
      @JsonKey(name: 'ExpectedLocationCodes')
      final List<String>? expectedLocationCodes,
      @JsonKey(name: 'ExpectedLocationNames')
      final String? expectedLocationNames}) = _$BorrowReturnLocationVerifyImpl;

  factory _BorrowReturnLocationVerify.fromJson(Map<String, dynamic> json) =
      _$BorrowReturnLocationVerifyImpl.fromJson;

  @override

  /// Vị trí quét có đúng vị trí quy định hay không.
  @JsonKey(name: 'IsValid')
  bool? get isValid;
  @override

  /// Có cần tự gán vị trí quét cho sản phẩm hay không.
  @JsonKey(name: 'ShouldAutoAssignLocation')
  bool? get shouldAutoAssignLocation;
  @override

  /// Thông báo kết quả (tiếng Việt, sẵn để hiển thị).
  @JsonKey(name: 'Message')
  String? get message;
  @override

  /// Id vị trí đã quét.
  @JsonKey(name: 'ScannedLocationID')
  int? get scannedLocationId;
  @override

  /// Mã vị trí đã quét.
  @JsonKey(name: 'ScannedLocationCode')
  String? get scannedLocationCode;
  @override

  /// Tên vị trí đã quét.
  @JsonKey(name: 'ScannedLocationName')
  String? get scannedLocationName;
  @override

  /// Danh sách id vị trí quy định.
  @JsonKey(name: 'ExpectedLocationIDs')
  List<int>? get expectedLocationIds;
  @override

  /// Danh sách mã vị trí quy định.
  @JsonKey(name: 'ExpectedLocationCodes')
  List<String>? get expectedLocationCodes;
  @override

  /// Tên đầy đủ vị trí quy định.
  @JsonKey(name: 'ExpectedLocationNames')
  String? get expectedLocationNames;
  @override
  @JsonKey(ignore: true)
  _$$BorrowReturnLocationVerifyImplCopyWith<_$BorrowReturnLocationVerifyImpl>
      get copyWith => throw _privateConstructorUsedError;
}

BorrowReturnQrPayload _$BorrowReturnQrPayloadFromJson(
    Map<String, dynamic> json) {
  return _BorrowReturnQrPayload.fromJson(json);
}

/// @nodoc
mixin _$BorrowReturnQrPayload {
  /// Id bản ghi lịch sử trả sản phẩm.
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Id mã QR sản phẩm.
  @JsonKey(name: 'ProductRTCQRCodeID')
  int? get productRtcQrCodeId => throw _privateConstructorUsedError;

  /// Id sản phẩm RTC.
  @JsonKey(name: 'ProductRTCID')
  int? get productRtcId => throw _privateConstructorUsedError;

  /// Id vị trí đã quét (ô Modula trong kho).
  @JsonKey(name: 'ProductLocationID')
  int? get productLocationId => throw _privateConstructorUsedError;

  /// Trạng thái đăng ký trả (4 = đăng ký trả).
  @JsonKey(name: 'Status')
  int? get status => throw _privateConstructorUsedError;

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BorrowReturnQrPayloadCopyWith<BorrowReturnQrPayload> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BorrowReturnQrPayloadCopyWith<$Res> {
  factory $BorrowReturnQrPayloadCopyWith(BorrowReturnQrPayload value,
          $Res Function(BorrowReturnQrPayload) then) =
      _$BorrowReturnQrPayloadCopyWithImpl<$Res, BorrowReturnQrPayload>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'ProductRTCQRCodeID') int? productRtcQrCodeId,
      @JsonKey(name: 'ProductRTCID') int? productRtcId,
      @JsonKey(name: 'ProductLocationID') int? productLocationId,
      @JsonKey(name: 'Status') int? status,
      @JsonKey(name: 'WarehouseID') int? warehouseId});
}

/// @nodoc
class _$BorrowReturnQrPayloadCopyWithImpl<$Res,
        $Val extends BorrowReturnQrPayload>
    implements $BorrowReturnQrPayloadCopyWith<$Res> {
  _$BorrowReturnQrPayloadCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? productRtcQrCodeId = freezed,
    Object? productRtcId = freezed,
    Object? productLocationId = freezed,
    Object? status = freezed,
    Object? warehouseId = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      productRtcQrCodeId: freezed == productRtcQrCodeId
          ? _value.productRtcQrCodeId
          : productRtcQrCodeId // ignore: cast_nullable_to_non_nullable
              as int?,
      productRtcId: freezed == productRtcId
          ? _value.productRtcId
          : productRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productLocationId: freezed == productLocationId
          ? _value.productLocationId
          : productLocationId // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BorrowReturnQrPayloadImplCopyWith<$Res>
    implements $BorrowReturnQrPayloadCopyWith<$Res> {
  factory _$$BorrowReturnQrPayloadImplCopyWith(
          _$BorrowReturnQrPayloadImpl value,
          $Res Function(_$BorrowReturnQrPayloadImpl) then) =
      __$$BorrowReturnQrPayloadImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'ProductRTCQRCodeID') int? productRtcQrCodeId,
      @JsonKey(name: 'ProductRTCID') int? productRtcId,
      @JsonKey(name: 'ProductLocationID') int? productLocationId,
      @JsonKey(name: 'Status') int? status,
      @JsonKey(name: 'WarehouseID') int? warehouseId});
}

/// @nodoc
class __$$BorrowReturnQrPayloadImplCopyWithImpl<$Res>
    extends _$BorrowReturnQrPayloadCopyWithImpl<$Res,
        _$BorrowReturnQrPayloadImpl>
    implements _$$BorrowReturnQrPayloadImplCopyWith<$Res> {
  __$$BorrowReturnQrPayloadImplCopyWithImpl(_$BorrowReturnQrPayloadImpl _value,
      $Res Function(_$BorrowReturnQrPayloadImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? productRtcQrCodeId = freezed,
    Object? productRtcId = freezed,
    Object? productLocationId = freezed,
    Object? status = freezed,
    Object? warehouseId = freezed,
  }) {
    return _then(_$BorrowReturnQrPayloadImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      productRtcQrCodeId: freezed == productRtcQrCodeId
          ? _value.productRtcQrCodeId
          : productRtcQrCodeId // ignore: cast_nullable_to_non_nullable
              as int?,
      productRtcId: freezed == productRtcId
          ? _value.productRtcId
          : productRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productLocationId: freezed == productLocationId
          ? _value.productLocationId
          : productLocationId // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BorrowReturnQrPayloadImpl implements _BorrowReturnQrPayload {
  const _$BorrowReturnQrPayloadImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'ProductRTCQRCodeID') this.productRtcQrCodeId,
      @JsonKey(name: 'ProductRTCID') this.productRtcId,
      @JsonKey(name: 'ProductLocationID') this.productLocationId,
      @JsonKey(name: 'Status') this.status,
      @JsonKey(name: 'WarehouseID') this.warehouseId});

  factory _$BorrowReturnQrPayloadImpl.fromJson(Map<String, dynamic> json) =>
      _$$BorrowReturnQrPayloadImplFromJson(json);

  /// Id bản ghi lịch sử trả sản phẩm.
  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Id mã QR sản phẩm.
  @override
  @JsonKey(name: 'ProductRTCQRCodeID')
  final int? productRtcQrCodeId;

  /// Id sản phẩm RTC.
  @override
  @JsonKey(name: 'ProductRTCID')
  final int? productRtcId;

  /// Id vị trí đã quét (ô Modula trong kho).
  @override
  @JsonKey(name: 'ProductLocationID')
  final int? productLocationId;

  /// Trạng thái đăng ký trả (4 = đăng ký trả).
  @override
  @JsonKey(name: 'Status')
  final int? status;

  /// Id kho.
  @override
  @JsonKey(name: 'WarehouseID')
  final int? warehouseId;

  @override
  String toString() {
    return 'BorrowReturnQrPayload(id: $id, productRtcQrCodeId: $productRtcQrCodeId, productRtcId: $productRtcId, productLocationId: $productLocationId, status: $status, warehouseId: $warehouseId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BorrowReturnQrPayloadImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.productRtcQrCodeId, productRtcQrCodeId) ||
                other.productRtcQrCodeId == productRtcQrCodeId) &&
            (identical(other.productRtcId, productRtcId) ||
                other.productRtcId == productRtcId) &&
            (identical(other.productLocationId, productLocationId) ||
                other.productLocationId == productLocationId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, productRtcQrCodeId,
      productRtcId, productLocationId, status, warehouseId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BorrowReturnQrPayloadImplCopyWith<_$BorrowReturnQrPayloadImpl>
      get copyWith => __$$BorrowReturnQrPayloadImplCopyWithImpl<
          _$BorrowReturnQrPayloadImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BorrowReturnQrPayloadImplToJson(
      this,
    );
  }
}

abstract class _BorrowReturnQrPayload implements BorrowReturnQrPayload {
  const factory _BorrowReturnQrPayload(
          {@JsonKey(name: 'ID') final int? id,
          @JsonKey(name: 'ProductRTCQRCodeID') final int? productRtcQrCodeId,
          @JsonKey(name: 'ProductRTCID') final int? productRtcId,
          @JsonKey(name: 'ProductLocationID') final int? productLocationId,
          @JsonKey(name: 'Status') final int? status,
          @JsonKey(name: 'WarehouseID') final int? warehouseId}) =
      _$BorrowReturnQrPayloadImpl;

  factory _BorrowReturnQrPayload.fromJson(Map<String, dynamic> json) =
      _$BorrowReturnQrPayloadImpl.fromJson;

  @override

  /// Id bản ghi lịch sử trả sản phẩm.
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Id mã QR sản phẩm.
  @JsonKey(name: 'ProductRTCQRCodeID')
  int? get productRtcQrCodeId;
  @override

  /// Id sản phẩm RTC.
  @JsonKey(name: 'ProductRTCID')
  int? get productRtcId;
  @override

  /// Id vị trí đã quét (ô Modula trong kho).
  @JsonKey(name: 'ProductLocationID')
  int? get productLocationId;
  @override

  /// Trạng thái đăng ký trả (4 = đăng ký trả).
  @JsonKey(name: 'Status')
  int? get status;
  @override

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId;
  @override
  @JsonKey(ignore: true)
  _$$BorrowReturnQrPayloadImplCopyWith<_$BorrowReturnQrPayloadImpl>
      get copyWith => throw _privateConstructorUsedError;
}

BorrowReturnItem _$BorrowReturnItemFromJson(Map<String, dynamic> json) {
  return _BorrowReturnItem.fromJson(json);
}

/// @nodoc
mixin _$BorrowReturnItem {
  /// Id bản ghi lịch sử trả sản phẩm.
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Id phiếu mượn gốc.
  @JsonKey(name: 'HistoryProductRTCID')
  int? get historyProductRtcId => throw _privateConstructorUsedError;

  /// Id mã QR sản phẩm.
  @JsonKey(name: 'ProductRTCQRCodeID')
  int? get productRtcQrCodeId => throw _privateConstructorUsedError;

  /// Id sản phẩm RTC.
  @JsonKey(name: 'ProductRTCID')
  int? get productRtcId => throw _privateConstructorUsedError;

  /// Mã QR sản phẩm — dùng để quét / nhập tay đối chiếu.
  @JsonKey(name: 'ProductQRCode')
  String? get productQrCode => throw _privateConstructorUsedError;

  /// Mã sản phẩm.
  @JsonKey(name: 'ProductCode')
  String? get productCode => throw _privateConstructorUsedError;

  /// Tên sản phẩm.
  @JsonKey(name: 'ProductName')
  String? get productName => throw _privateConstructorUsedError;

  /// Mã nội bộ sản phẩm.
  @JsonKey(name: 'ProductCodeRTC')
  String? get productCodeRtc => throw _privateConstructorUsedError;

  /// Địa chỉ lưu kho của sản phẩm.
  @JsonKey(name: 'AddressBox')
  String? get addressBox => throw _privateConstructorUsedError;

  /// Ghi chú.
  @JsonKey(name: 'Note')
  String? get note => throw _privateConstructorUsedError;

  /// Số lượng mượn.
  @JsonKey(name: 'NumberBorrow')
  double? get numberBorrow => throw _privateConstructorUsedError;

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId => throw _privateConstructorUsedError;

  /// Danh sách id vị trí quy định được phép trả.
  @JsonKey(name: 'ExpectedLocationIDs')
  List<int>? get expectedLocationIds => throw _privateConstructorUsedError;

  /// Danh sách mã vị trí quy định được phép trả.
  @JsonKey(name: 'ExpectedLocationCodes')
  List<String>? get expectedLocationCodes => throw _privateConstructorUsedError;

  /// Tên đầy đủ của các vị trí quy định.
  @JsonKey(name: 'ExpectedLocationNames')
  String? get expectedLocationNames => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BorrowReturnItemCopyWith<BorrowReturnItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BorrowReturnItemCopyWith<$Res> {
  factory $BorrowReturnItemCopyWith(
          BorrowReturnItem value, $Res Function(BorrowReturnItem) then) =
      _$BorrowReturnItemCopyWithImpl<$Res, BorrowReturnItem>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'HistoryProductRTCID') int? historyProductRtcId,
      @JsonKey(name: 'ProductRTCQRCodeID') int? productRtcQrCodeId,
      @JsonKey(name: 'ProductRTCID') int? productRtcId,
      @JsonKey(name: 'ProductQRCode') String? productQrCode,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'ProductCodeRTC') String? productCodeRtc,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'NumberBorrow') double? numberBorrow,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'ExpectedLocationIDs') List<int>? expectedLocationIds,
      @JsonKey(name: 'ExpectedLocationCodes')
      List<String>? expectedLocationCodes,
      @JsonKey(name: 'ExpectedLocationNames') String? expectedLocationNames});
}

/// @nodoc
class _$BorrowReturnItemCopyWithImpl<$Res, $Val extends BorrowReturnItem>
    implements $BorrowReturnItemCopyWith<$Res> {
  _$BorrowReturnItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? historyProductRtcId = freezed,
    Object? productRtcQrCodeId = freezed,
    Object? productRtcId = freezed,
    Object? productQrCode = freezed,
    Object? productCode = freezed,
    Object? productName = freezed,
    Object? productCodeRtc = freezed,
    Object? addressBox = freezed,
    Object? note = freezed,
    Object? numberBorrow = freezed,
    Object? warehouseId = freezed,
    Object? expectedLocationIds = freezed,
    Object? expectedLocationCodes = freezed,
    Object? expectedLocationNames = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      historyProductRtcId: freezed == historyProductRtcId
          ? _value.historyProductRtcId
          : historyProductRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productRtcQrCodeId: freezed == productRtcQrCodeId
          ? _value.productRtcQrCodeId
          : productRtcQrCodeId // ignore: cast_nullable_to_non_nullable
              as int?,
      productRtcId: freezed == productRtcId
          ? _value.productRtcId
          : productRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productQrCode: freezed == productQrCode
          ? _value.productQrCode
          : productQrCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productCode: freezed == productCode
          ? _value.productCode
          : productCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      productCodeRtc: freezed == productCodeRtc
          ? _value.productCodeRtc
          : productCodeRtc // ignore: cast_nullable_to_non_nullable
              as String?,
      addressBox: freezed == addressBox
          ? _value.addressBox
          : addressBox // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      numberBorrow: freezed == numberBorrow
          ? _value.numberBorrow
          : numberBorrow // ignore: cast_nullable_to_non_nullable
              as double?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      expectedLocationIds: freezed == expectedLocationIds
          ? _value.expectedLocationIds
          : expectedLocationIds // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      expectedLocationCodes: freezed == expectedLocationCodes
          ? _value.expectedLocationCodes
          : expectedLocationCodes // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      expectedLocationNames: freezed == expectedLocationNames
          ? _value.expectedLocationNames
          : expectedLocationNames // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BorrowReturnItemImplCopyWith<$Res>
    implements $BorrowReturnItemCopyWith<$Res> {
  factory _$$BorrowReturnItemImplCopyWith(_$BorrowReturnItemImpl value,
          $Res Function(_$BorrowReturnItemImpl) then) =
      __$$BorrowReturnItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'HistoryProductRTCID') int? historyProductRtcId,
      @JsonKey(name: 'ProductRTCQRCodeID') int? productRtcQrCodeId,
      @JsonKey(name: 'ProductRTCID') int? productRtcId,
      @JsonKey(name: 'ProductQRCode') String? productQrCode,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'ProductCodeRTC') String? productCodeRtc,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'NumberBorrow') double? numberBorrow,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'ExpectedLocationIDs') List<int>? expectedLocationIds,
      @JsonKey(name: 'ExpectedLocationCodes')
      List<String>? expectedLocationCodes,
      @JsonKey(name: 'ExpectedLocationNames') String? expectedLocationNames});
}

/// @nodoc
class __$$BorrowReturnItemImplCopyWithImpl<$Res>
    extends _$BorrowReturnItemCopyWithImpl<$Res, _$BorrowReturnItemImpl>
    implements _$$BorrowReturnItemImplCopyWith<$Res> {
  __$$BorrowReturnItemImplCopyWithImpl(_$BorrowReturnItemImpl _value,
      $Res Function(_$BorrowReturnItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? historyProductRtcId = freezed,
    Object? productRtcQrCodeId = freezed,
    Object? productRtcId = freezed,
    Object? productQrCode = freezed,
    Object? productCode = freezed,
    Object? productName = freezed,
    Object? productCodeRtc = freezed,
    Object? addressBox = freezed,
    Object? note = freezed,
    Object? numberBorrow = freezed,
    Object? warehouseId = freezed,
    Object? expectedLocationIds = freezed,
    Object? expectedLocationCodes = freezed,
    Object? expectedLocationNames = freezed,
  }) {
    return _then(_$BorrowReturnItemImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      historyProductRtcId: freezed == historyProductRtcId
          ? _value.historyProductRtcId
          : historyProductRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productRtcQrCodeId: freezed == productRtcQrCodeId
          ? _value.productRtcQrCodeId
          : productRtcQrCodeId // ignore: cast_nullable_to_non_nullable
              as int?,
      productRtcId: freezed == productRtcId
          ? _value.productRtcId
          : productRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productQrCode: freezed == productQrCode
          ? _value.productQrCode
          : productQrCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productCode: freezed == productCode
          ? _value.productCode
          : productCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      productCodeRtc: freezed == productCodeRtc
          ? _value.productCodeRtc
          : productCodeRtc // ignore: cast_nullable_to_non_nullable
              as String?,
      addressBox: freezed == addressBox
          ? _value.addressBox
          : addressBox // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      numberBorrow: freezed == numberBorrow
          ? _value.numberBorrow
          : numberBorrow // ignore: cast_nullable_to_non_nullable
              as double?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      expectedLocationIds: freezed == expectedLocationIds
          ? _value._expectedLocationIds
          : expectedLocationIds // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      expectedLocationCodes: freezed == expectedLocationCodes
          ? _value._expectedLocationCodes
          : expectedLocationCodes // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      expectedLocationNames: freezed == expectedLocationNames
          ? _value.expectedLocationNames
          : expectedLocationNames // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BorrowReturnItemImpl implements _BorrowReturnItem {
  const _$BorrowReturnItemImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'HistoryProductRTCID') this.historyProductRtcId,
      @JsonKey(name: 'ProductRTCQRCodeID') this.productRtcQrCodeId,
      @JsonKey(name: 'ProductRTCID') this.productRtcId,
      @JsonKey(name: 'ProductQRCode') this.productQrCode,
      @JsonKey(name: 'ProductCode') this.productCode,
      @JsonKey(name: 'ProductName') this.productName,
      @JsonKey(name: 'ProductCodeRTC') this.productCodeRtc,
      @JsonKey(name: 'AddressBox') this.addressBox,
      @JsonKey(name: 'Note') this.note,
      @JsonKey(name: 'NumberBorrow') this.numberBorrow,
      @JsonKey(name: 'WarehouseID') this.warehouseId,
      @JsonKey(name: 'ExpectedLocationIDs')
      final List<int>? expectedLocationIds,
      @JsonKey(name: 'ExpectedLocationCodes')
      final List<String>? expectedLocationCodes,
      @JsonKey(name: 'ExpectedLocationNames') this.expectedLocationNames})
      : _expectedLocationIds = expectedLocationIds,
        _expectedLocationCodes = expectedLocationCodes;

  factory _$BorrowReturnItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$BorrowReturnItemImplFromJson(json);

  /// Id bản ghi lịch sử trả sản phẩm.
  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Id phiếu mượn gốc.
  @override
  @JsonKey(name: 'HistoryProductRTCID')
  final int? historyProductRtcId;

  /// Id mã QR sản phẩm.
  @override
  @JsonKey(name: 'ProductRTCQRCodeID')
  final int? productRtcQrCodeId;

  /// Id sản phẩm RTC.
  @override
  @JsonKey(name: 'ProductRTCID')
  final int? productRtcId;

  /// Mã QR sản phẩm — dùng để quét / nhập tay đối chiếu.
  @override
  @JsonKey(name: 'ProductQRCode')
  final String? productQrCode;

  /// Mã sản phẩm.
  @override
  @JsonKey(name: 'ProductCode')
  final String? productCode;

  /// Tên sản phẩm.
  @override
  @JsonKey(name: 'ProductName')
  final String? productName;

  /// Mã nội bộ sản phẩm.
  @override
  @JsonKey(name: 'ProductCodeRTC')
  final String? productCodeRtc;

  /// Địa chỉ lưu kho của sản phẩm.
  @override
  @JsonKey(name: 'AddressBox')
  final String? addressBox;

  /// Ghi chú.
  @override
  @JsonKey(name: 'Note')
  final String? note;

  /// Số lượng mượn.
  @override
  @JsonKey(name: 'NumberBorrow')
  final double? numberBorrow;

  /// Id kho.
  @override
  @JsonKey(name: 'WarehouseID')
  final int? warehouseId;

  /// Danh sách id vị trí quy định được phép trả.
  final List<int>? _expectedLocationIds;

  /// Danh sách id vị trí quy định được phép trả.
  @override
  @JsonKey(name: 'ExpectedLocationIDs')
  List<int>? get expectedLocationIds {
    final value = _expectedLocationIds;
    if (value == null) return null;
    if (_expectedLocationIds is EqualUnmodifiableListView)
      return _expectedLocationIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Danh sách mã vị trí quy định được phép trả.
  final List<String>? _expectedLocationCodes;

  /// Danh sách mã vị trí quy định được phép trả.
  @override
  @JsonKey(name: 'ExpectedLocationCodes')
  List<String>? get expectedLocationCodes {
    final value = _expectedLocationCodes;
    if (value == null) return null;
    if (_expectedLocationCodes is EqualUnmodifiableListView)
      return _expectedLocationCodes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Tên đầy đủ của các vị trí quy định.
  @override
  @JsonKey(name: 'ExpectedLocationNames')
  final String? expectedLocationNames;

  @override
  String toString() {
    return 'BorrowReturnItem(id: $id, historyProductRtcId: $historyProductRtcId, productRtcQrCodeId: $productRtcQrCodeId, productRtcId: $productRtcId, productQrCode: $productQrCode, productCode: $productCode, productName: $productName, productCodeRtc: $productCodeRtc, addressBox: $addressBox, note: $note, numberBorrow: $numberBorrow, warehouseId: $warehouseId, expectedLocationIds: $expectedLocationIds, expectedLocationCodes: $expectedLocationCodes, expectedLocationNames: $expectedLocationNames)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BorrowReturnItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.historyProductRtcId, historyProductRtcId) ||
                other.historyProductRtcId == historyProductRtcId) &&
            (identical(other.productRtcQrCodeId, productRtcQrCodeId) ||
                other.productRtcQrCodeId == productRtcQrCodeId) &&
            (identical(other.productRtcId, productRtcId) ||
                other.productRtcId == productRtcId) &&
            (identical(other.productQrCode, productQrCode) ||
                other.productQrCode == productQrCode) &&
            (identical(other.productCode, productCode) ||
                other.productCode == productCode) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.productCodeRtc, productCodeRtc) ||
                other.productCodeRtc == productCodeRtc) &&
            (identical(other.addressBox, addressBox) ||
                other.addressBox == addressBox) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.numberBorrow, numberBorrow) ||
                other.numberBorrow == numberBorrow) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            const DeepCollectionEquality()
                .equals(other._expectedLocationIds, _expectedLocationIds) &&
            const DeepCollectionEquality()
                .equals(other._expectedLocationCodes, _expectedLocationCodes) &&
            (identical(other.expectedLocationNames, expectedLocationNames) ||
                other.expectedLocationNames == expectedLocationNames));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      historyProductRtcId,
      productRtcQrCodeId,
      productRtcId,
      productQrCode,
      productCode,
      productName,
      productCodeRtc,
      addressBox,
      note,
      numberBorrow,
      warehouseId,
      const DeepCollectionEquality().hash(_expectedLocationIds),
      const DeepCollectionEquality().hash(_expectedLocationCodes),
      expectedLocationNames);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BorrowReturnItemImplCopyWith<_$BorrowReturnItemImpl> get copyWith =>
      __$$BorrowReturnItemImplCopyWithImpl<_$BorrowReturnItemImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BorrowReturnItemImplToJson(
      this,
    );
  }
}

abstract class _BorrowReturnItem implements BorrowReturnItem {
  const factory _BorrowReturnItem(
      {@JsonKey(name: 'ID') final int? id,
      @JsonKey(name: 'HistoryProductRTCID') final int? historyProductRtcId,
      @JsonKey(name: 'ProductRTCQRCodeID') final int? productRtcQrCodeId,
      @JsonKey(name: 'ProductRTCID') final int? productRtcId,
      @JsonKey(name: 'ProductQRCode') final String? productQrCode,
      @JsonKey(name: 'ProductCode') final String? productCode,
      @JsonKey(name: 'ProductName') final String? productName,
      @JsonKey(name: 'ProductCodeRTC') final String? productCodeRtc,
      @JsonKey(name: 'AddressBox') final String? addressBox,
      @JsonKey(name: 'Note') final String? note,
      @JsonKey(name: 'NumberBorrow') final double? numberBorrow,
      @JsonKey(name: 'WarehouseID') final int? warehouseId,
      @JsonKey(name: 'ExpectedLocationIDs')
      final List<int>? expectedLocationIds,
      @JsonKey(name: 'ExpectedLocationCodes')
      final List<String>? expectedLocationCodes,
      @JsonKey(name: 'ExpectedLocationNames')
      final String? expectedLocationNames}) = _$BorrowReturnItemImpl;

  factory _BorrowReturnItem.fromJson(Map<String, dynamic> json) =
      _$BorrowReturnItemImpl.fromJson;

  @override

  /// Id bản ghi lịch sử trả sản phẩm.
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Id phiếu mượn gốc.
  @JsonKey(name: 'HistoryProductRTCID')
  int? get historyProductRtcId;
  @override

  /// Id mã QR sản phẩm.
  @JsonKey(name: 'ProductRTCQRCodeID')
  int? get productRtcQrCodeId;
  @override

  /// Id sản phẩm RTC.
  @JsonKey(name: 'ProductRTCID')
  int? get productRtcId;
  @override

  /// Mã QR sản phẩm — dùng để quét / nhập tay đối chiếu.
  @JsonKey(name: 'ProductQRCode')
  String? get productQrCode;
  @override

  /// Mã sản phẩm.
  @JsonKey(name: 'ProductCode')
  String? get productCode;
  @override

  /// Tên sản phẩm.
  @JsonKey(name: 'ProductName')
  String? get productName;
  @override

  /// Mã nội bộ sản phẩm.
  @JsonKey(name: 'ProductCodeRTC')
  String? get productCodeRtc;
  @override

  /// Địa chỉ lưu kho của sản phẩm.
  @JsonKey(name: 'AddressBox')
  String? get addressBox;
  @override

  /// Ghi chú.
  @JsonKey(name: 'Note')
  String? get note;
  @override

  /// Số lượng mượn.
  @JsonKey(name: 'NumberBorrow')
  double? get numberBorrow;
  @override

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId;
  @override

  /// Danh sách id vị trí quy định được phép trả.
  @JsonKey(name: 'ExpectedLocationIDs')
  List<int>? get expectedLocationIds;
  @override

  /// Danh sách mã vị trí quy định được phép trả.
  @JsonKey(name: 'ExpectedLocationCodes')
  List<String>? get expectedLocationCodes;
  @override

  /// Tên đầy đủ của các vị trí quy định.
  @JsonKey(name: 'ExpectedLocationNames')
  String? get expectedLocationNames;
  @override
  @JsonKey(ignore: true)
  _$$BorrowReturnItemImplCopyWith<_$BorrowReturnItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
