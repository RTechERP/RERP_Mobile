// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_lookup_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProductLookupRackShelf _$ProductLookupRackShelfFromJson(
    Map<String, dynamic> json) {
  return _ProductLookupRackShelf.fromJson(json);
}

/// @nodoc
mixin _$ProductLookupRackShelf {
  /// Id kệ / giá.
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId => throw _privateConstructorUsedError;

  /// Loại kho (1 = kho demo, 2 = kho AGV).
  @JsonKey(name: 'WarehouseType')
  int? get warehouseType => throw _privateConstructorUsedError;

  /// Id kệ cha — `null` hoặc `<= 0` nghĩa là bản ghi này là kệ.
  @JsonKey(name: 'ParentID')
  int? get parentId => throw _privateConstructorUsedError;

  /// Mã kệ / giá.
  @JsonKey(name: 'Code')
  String? get code => throw _privateConstructorUsedError;

  /// Tên kệ / giá.
  @JsonKey(name: 'Name')
  String? get name => throw _privateConstructorUsedError;

  /// Mã kệ cha.
  @JsonKey(name: 'ParentCode')
  String? get parentCode => throw _privateConstructorUsedError;

  /// Tên kệ cha.
  @JsonKey(name: 'ParentName')
  String? get parentName => throw _privateConstructorUsedError;

  /// Số giá con của kệ.
  @JsonKey(name: 'ChildCount')
  int? get childCount => throw _privateConstructorUsedError;

  /// Số vị trí thuộc kệ / giá.
  @JsonKey(name: 'LocationCount')
  int? get locationCount => throw _privateConstructorUsedError;

  /// Số sản phẩm đang được gán tại kệ / giá.
  @JsonKey(name: 'AssignedProductCount')
  int? get assignedProductCount => throw _privateConstructorUsedError;

  /// Thứ tự hiển thị.
  @JsonKey(name: 'STT')
  int? get stt => throw _privateConstructorUsedError;

  /// Đã bị xoá hay chưo (server có thể trả `true` hoặc `1`).
  @JsonKey(name: 'IsDeleted')
  Object? get isDeleted => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductLookupRackShelfCopyWith<ProductLookupRackShelf> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductLookupRackShelfCopyWith<$Res> {
  factory $ProductLookupRackShelfCopyWith(ProductLookupRackShelf value,
          $Res Function(ProductLookupRackShelf) then) =
      _$ProductLookupRackShelfCopyWithImpl<$Res, ProductLookupRackShelf>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'WarehouseType') int? warehouseType,
      @JsonKey(name: 'ParentID') int? parentId,
      @JsonKey(name: 'Code') String? code,
      @JsonKey(name: 'Name') String? name,
      @JsonKey(name: 'ParentCode') String? parentCode,
      @JsonKey(name: 'ParentName') String? parentName,
      @JsonKey(name: 'ChildCount') int? childCount,
      @JsonKey(name: 'LocationCount') int? locationCount,
      @JsonKey(name: 'AssignedProductCount') int? assignedProductCount,
      @JsonKey(name: 'STT') int? stt,
      @JsonKey(name: 'IsDeleted') Object? isDeleted});
}

/// @nodoc
class _$ProductLookupRackShelfCopyWithImpl<$Res,
        $Val extends ProductLookupRackShelf>
    implements $ProductLookupRackShelfCopyWith<$Res> {
  _$ProductLookupRackShelfCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? warehouseId = freezed,
    Object? warehouseType = freezed,
    Object? parentId = freezed,
    Object? code = freezed,
    Object? name = freezed,
    Object? parentCode = freezed,
    Object? parentName = freezed,
    Object? childCount = freezed,
    Object? locationCount = freezed,
    Object? assignedProductCount = freezed,
    Object? stt = freezed,
    Object? isDeleted = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseType: freezed == warehouseType
          ? _value.warehouseType
          : warehouseType // ignore: cast_nullable_to_non_nullable
              as int?,
      parentId: freezed == parentId
          ? _value.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      parentCode: freezed == parentCode
          ? _value.parentCode
          : parentCode // ignore: cast_nullable_to_non_nullable
              as String?,
      parentName: freezed == parentName
          ? _value.parentName
          : parentName // ignore: cast_nullable_to_non_nullable
              as String?,
      childCount: freezed == childCount
          ? _value.childCount
          : childCount // ignore: cast_nullable_to_non_nullable
              as int?,
      locationCount: freezed == locationCount
          ? _value.locationCount
          : locationCount // ignore: cast_nullable_to_non_nullable
              as int?,
      assignedProductCount: freezed == assignedProductCount
          ? _value.assignedProductCount
          : assignedProductCount // ignore: cast_nullable_to_non_nullable
              as int?,
      stt: freezed == stt
          ? _value.stt
          : stt // ignore: cast_nullable_to_non_nullable
              as int?,
      isDeleted: freezed == isDeleted ? _value.isDeleted : isDeleted,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductLookupRackShelfImplCopyWith<$Res>
    implements $ProductLookupRackShelfCopyWith<$Res> {
  factory _$$ProductLookupRackShelfImplCopyWith(
          _$ProductLookupRackShelfImpl value,
          $Res Function(_$ProductLookupRackShelfImpl) then) =
      __$$ProductLookupRackShelfImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'WarehouseType') int? warehouseType,
      @JsonKey(name: 'ParentID') int? parentId,
      @JsonKey(name: 'Code') String? code,
      @JsonKey(name: 'Name') String? name,
      @JsonKey(name: 'ParentCode') String? parentCode,
      @JsonKey(name: 'ParentName') String? parentName,
      @JsonKey(name: 'ChildCount') int? childCount,
      @JsonKey(name: 'LocationCount') int? locationCount,
      @JsonKey(name: 'AssignedProductCount') int? assignedProductCount,
      @JsonKey(name: 'STT') int? stt,
      @JsonKey(name: 'IsDeleted') Object? isDeleted});
}

/// @nodoc
class __$$ProductLookupRackShelfImplCopyWithImpl<$Res>
    extends _$ProductLookupRackShelfCopyWithImpl<$Res,
        _$ProductLookupRackShelfImpl>
    implements _$$ProductLookupRackShelfImplCopyWith<$Res> {
  __$$ProductLookupRackShelfImplCopyWithImpl(
      _$ProductLookupRackShelfImpl _value,
      $Res Function(_$ProductLookupRackShelfImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? warehouseId = freezed,
    Object? warehouseType = freezed,
    Object? parentId = freezed,
    Object? code = freezed,
    Object? name = freezed,
    Object? parentCode = freezed,
    Object? parentName = freezed,
    Object? childCount = freezed,
    Object? locationCount = freezed,
    Object? assignedProductCount = freezed,
    Object? stt = freezed,
    Object? isDeleted = freezed,
  }) {
    return _then(_$ProductLookupRackShelfImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseType: freezed == warehouseType
          ? _value.warehouseType
          : warehouseType // ignore: cast_nullable_to_non_nullable
              as int?,
      parentId: freezed == parentId
          ? _value.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      parentCode: freezed == parentCode
          ? _value.parentCode
          : parentCode // ignore: cast_nullable_to_non_nullable
              as String?,
      parentName: freezed == parentName
          ? _value.parentName
          : parentName // ignore: cast_nullable_to_non_nullable
              as String?,
      childCount: freezed == childCount
          ? _value.childCount
          : childCount // ignore: cast_nullable_to_non_nullable
              as int?,
      locationCount: freezed == locationCount
          ? _value.locationCount
          : locationCount // ignore: cast_nullable_to_non_nullable
              as int?,
      assignedProductCount: freezed == assignedProductCount
          ? _value.assignedProductCount
          : assignedProductCount // ignore: cast_nullable_to_non_nullable
              as int?,
      stt: freezed == stt
          ? _value.stt
          : stt // ignore: cast_nullable_to_non_nullable
              as int?,
      isDeleted: freezed == isDeleted ? _value.isDeleted : isDeleted,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductLookupRackShelfImpl implements _ProductLookupRackShelf {
  const _$ProductLookupRackShelfImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'WarehouseID') this.warehouseId,
      @JsonKey(name: 'WarehouseType') this.warehouseType,
      @JsonKey(name: 'ParentID') this.parentId,
      @JsonKey(name: 'Code') this.code,
      @JsonKey(name: 'Name') this.name,
      @JsonKey(name: 'ParentCode') this.parentCode,
      @JsonKey(name: 'ParentName') this.parentName,
      @JsonKey(name: 'ChildCount') this.childCount,
      @JsonKey(name: 'LocationCount') this.locationCount,
      @JsonKey(name: 'AssignedProductCount') this.assignedProductCount,
      @JsonKey(name: 'STT') this.stt,
      @JsonKey(name: 'IsDeleted') this.isDeleted});

  factory _$ProductLookupRackShelfImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductLookupRackShelfImplFromJson(json);

  /// Id kệ / giá.
  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Id kho.
  @override
  @JsonKey(name: 'WarehouseID')
  final int? warehouseId;

  /// Loại kho (1 = kho demo, 2 = kho AGV).
  @override
  @JsonKey(name: 'WarehouseType')
  final int? warehouseType;

  /// Id kệ cha — `null` hoặc `<= 0` nghĩa là bản ghi này là kệ.
  @override
  @JsonKey(name: 'ParentID')
  final int? parentId;

  /// Mã kệ / giá.
  @override
  @JsonKey(name: 'Code')
  final String? code;

  /// Tên kệ / giá.
  @override
  @JsonKey(name: 'Name')
  final String? name;

  /// Mã kệ cha.
  @override
  @JsonKey(name: 'ParentCode')
  final String? parentCode;

  /// Tên kệ cha.
  @override
  @JsonKey(name: 'ParentName')
  final String? parentName;

  /// Số giá con của kệ.
  @override
  @JsonKey(name: 'ChildCount')
  final int? childCount;

  /// Số vị trí thuộc kệ / giá.
  @override
  @JsonKey(name: 'LocationCount')
  final int? locationCount;

  /// Số sản phẩm đang được gán tại kệ / giá.
  @override
  @JsonKey(name: 'AssignedProductCount')
  final int? assignedProductCount;

  /// Thứ tự hiển thị.
  @override
  @JsonKey(name: 'STT')
  final int? stt;

  /// Đã bị xoá hay chưo (server có thể trả `true` hoặc `1`).
  @override
  @JsonKey(name: 'IsDeleted')
  final Object? isDeleted;

  @override
  String toString() {
    return 'ProductLookupRackShelf(id: $id, warehouseId: $warehouseId, warehouseType: $warehouseType, parentId: $parentId, code: $code, name: $name, parentCode: $parentCode, parentName: $parentName, childCount: $childCount, locationCount: $locationCount, assignedProductCount: $assignedProductCount, stt: $stt, isDeleted: $isDeleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductLookupRackShelfImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            (identical(other.warehouseType, warehouseType) ||
                other.warehouseType == warehouseType) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.parentCode, parentCode) ||
                other.parentCode == parentCode) &&
            (identical(other.parentName, parentName) ||
                other.parentName == parentName) &&
            (identical(other.childCount, childCount) ||
                other.childCount == childCount) &&
            (identical(other.locationCount, locationCount) ||
                other.locationCount == locationCount) &&
            (identical(other.assignedProductCount, assignedProductCount) ||
                other.assignedProductCount == assignedProductCount) &&
            (identical(other.stt, stt) || other.stt == stt) &&
            const DeepCollectionEquality().equals(other.isDeleted, isDeleted));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      warehouseId,
      warehouseType,
      parentId,
      code,
      name,
      parentCode,
      parentName,
      childCount,
      locationCount,
      assignedProductCount,
      stt,
      const DeepCollectionEquality().hash(isDeleted));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductLookupRackShelfImplCopyWith<_$ProductLookupRackShelfImpl>
      get copyWith => __$$ProductLookupRackShelfImplCopyWithImpl<
          _$ProductLookupRackShelfImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductLookupRackShelfImplToJson(
      this,
    );
  }
}

abstract class _ProductLookupRackShelf implements ProductLookupRackShelf {
  const factory _ProductLookupRackShelf(
      {@JsonKey(name: 'ID') final int? id,
      @JsonKey(name: 'WarehouseID') final int? warehouseId,
      @JsonKey(name: 'WarehouseType') final int? warehouseType,
      @JsonKey(name: 'ParentID') final int? parentId,
      @JsonKey(name: 'Code') final String? code,
      @JsonKey(name: 'Name') final String? name,
      @JsonKey(name: 'ParentCode') final String? parentCode,
      @JsonKey(name: 'ParentName') final String? parentName,
      @JsonKey(name: 'ChildCount') final int? childCount,
      @JsonKey(name: 'LocationCount') final int? locationCount,
      @JsonKey(name: 'AssignedProductCount') final int? assignedProductCount,
      @JsonKey(name: 'STT') final int? stt,
      @JsonKey(name: 'IsDeleted')
      final Object? isDeleted}) = _$ProductLookupRackShelfImpl;

  factory _ProductLookupRackShelf.fromJson(Map<String, dynamic> json) =
      _$ProductLookupRackShelfImpl.fromJson;

  @override

  /// Id kệ / giá.
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId;
  @override

  /// Loại kho (1 = kho demo, 2 = kho AGV).
  @JsonKey(name: 'WarehouseType')
  int? get warehouseType;
  @override

  /// Id kệ cha — `null` hoặc `<= 0` nghĩa là bản ghi này là kệ.
  @JsonKey(name: 'ParentID')
  int? get parentId;
  @override

  /// Mã kệ / giá.
  @JsonKey(name: 'Code')
  String? get code;
  @override

  /// Tên kệ / giá.
  @JsonKey(name: 'Name')
  String? get name;
  @override

  /// Mã kệ cha.
  @JsonKey(name: 'ParentCode')
  String? get parentCode;
  @override

  /// Tên kệ cha.
  @JsonKey(name: 'ParentName')
  String? get parentName;
  @override

  /// Số giá con của kệ.
  @JsonKey(name: 'ChildCount')
  int? get childCount;
  @override

  /// Số vị trí thuộc kệ / giá.
  @JsonKey(name: 'LocationCount')
  int? get locationCount;
  @override

  /// Số sản phẩm đang được gán tại kệ / giá.
  @JsonKey(name: 'AssignedProductCount')
  int? get assignedProductCount;
  @override

  /// Thứ tự hiển thị.
  @JsonKey(name: 'STT')
  int? get stt;
  @override

  /// Đã bị xoá hay chưo (server có thể trả `true` hoặc `1`).
  @JsonKey(name: 'IsDeleted')
  Object? get isDeleted;
  @override
  @JsonKey(ignore: true)
  _$$ProductLookupRackShelfImplCopyWith<_$ProductLookupRackShelfImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ProductLookupLocation _$ProductLookupLocationFromJson(
    Map<String, dynamic> json) {
  return _ProductLookupLocation.fromJson(json);
}

/// @nodoc
mixin _$ProductLookupLocation {
  /// Id vị trí.
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId => throw _privateConstructorUsedError;

  /// Loại kho (1 = kho demo, 2 = kho AGV).
  @JsonKey(name: 'WarehouseType')
  int? get warehouseType => throw _privateConstructorUsedError;

  /// Id kệ chứa vị trí.
  @JsonKey(name: 'RackID')
  int? get rackId => throw _privateConstructorUsedError;

  /// Mã kệ chứa vị trí.
  @JsonKey(name: 'RackCode')
  String? get rackCode => throw _privateConstructorUsedError;

  /// Tên kệ chứa vị trí.
  @JsonKey(name: 'RackName')
  String? get rackName => throw _privateConstructorUsedError;

  /// Id giá chứa vị trí.
  @JsonKey(name: 'ShelfID')
  int? get shelfId => throw _privateConstructorUsedError;

  /// Mã giá chứa vị trí.
  @JsonKey(name: 'ShelfCode')
  String? get shelfCode => throw _privateConstructorUsedError;

  /// Tên giá chứa vị trí.
  @JsonKey(name: 'ShelfName')
  String? get shelfName => throw _privateConstructorUsedError;

  /// Mã vị trí (vd. `K9.T3.VT3`).
  @JsonKey(name: 'LocationCode')
  String? get locationCode => throw _privateConstructorUsedError;

  /// Tên vị trí đầy đủ (vd. `Kệ 9 - Tầng 3 - Vị trí 3`).
  @JsonKey(name: 'LocationName')
  String? get locationName => throw _privateConstructorUsedError;

  /// Tên vị trí cũ (trước khi đổi mã vị trí).
  @JsonKey(name: 'OldLocationName')
  String? get oldLocationName => throw _privateConstructorUsedError;

  /// Đường dẫn phân cấp (vd. `K9 > K9.T3 > K9.T3.VT3`).
  @JsonKey(name: 'FullPathText')
  String? get fullPathText => throw _privateConstructorUsedError;

  /// Mã vị trị hiển thị.
  @JsonKey(name: 'LocationCodeDisplay')
  String? get locationCodeDisplay => throw _privateConstructorUsedError;

  /// Mã vị trí gốc (chưa qua xử lý chuẩn hoá).
  @JsonKey(name: 'RawLocationCode')
  String? get rawLocationCode => throw _privateConstructorUsedError;

  /// Mã E-Ink gắn tại vị trí (dùng để đối chiếu khi quét tem E-Ink).
  @JsonKey(name: 'EInkCode')
  String? get eInkCode => throw _privateConstructorUsedError;

  /// Loại vị trí (số).
  @JsonKey(name: 'LocationType')
  int? get locationType => throw _privateConstructorUsedError;

  /// Loại vị trị (nhãn).
  @JsonKey(name: 'LocationTypeText')
  String? get locationTypeText => throw _privateConstructorUsedError;

  /// Tọa độ X trên sơ đồ kho.
  @JsonKey(name: 'CoordinatesX')
  double? get coordinatesX => throw _privateConstructorUsedError;

  /// Tọa độ Y trên sơ đồ kho.
  @JsonKey(name: 'CoordinatesY')
  double? get coordinatesY => throw _privateConstructorUsedError;

  /// Ngày tạo bản ghi.
  @JsonKey(name: 'CreatedDate')
  DateTime? get createdDate => throw _privateConstructorUsedError;

  /// Người tạo bản ghi.
  @JsonKey(name: 'CreatedBy')
  String? get createdBy => throw _privateConstructorUsedError;

  /// Ngày cập nhật bản ghi.
  @JsonKey(name: 'UpdatedDate')
  DateTime? get updatedDate => throw _privateConstructorUsedError;

  /// Người cập nhật bản ghi.
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy => throw _privateConstructorUsedError;

  /// Thứ tự hiển thị.
  @JsonKey(name: 'STT')
  int? get stt => throw _privateConstructorUsedError;

  /// Đã bị xoá hay chưa (server có thể trả `true` hoặc `1`).
  @JsonKey(name: 'IsDeleted')
  Object? get isDeleted => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductLookupLocationCopyWith<ProductLookupLocation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductLookupLocationCopyWith<$Res> {
  factory $ProductLookupLocationCopyWith(ProductLookupLocation value,
          $Res Function(ProductLookupLocation) then) =
      _$ProductLookupLocationCopyWithImpl<$Res, ProductLookupLocation>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'WarehouseType') int? warehouseType,
      @JsonKey(name: 'RackID') int? rackId,
      @JsonKey(name: 'RackCode') String? rackCode,
      @JsonKey(name: 'RackName') String? rackName,
      @JsonKey(name: 'ShelfID') int? shelfId,
      @JsonKey(name: 'ShelfCode') String? shelfCode,
      @JsonKey(name: 'ShelfName') String? shelfName,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'OldLocationName') String? oldLocationName,
      @JsonKey(name: 'FullPathText') String? fullPathText,
      @JsonKey(name: 'LocationCodeDisplay') String? locationCodeDisplay,
      @JsonKey(name: 'RawLocationCode') String? rawLocationCode,
      @JsonKey(name: 'EInkCode') String? eInkCode,
      @JsonKey(name: 'LocationType') int? locationType,
      @JsonKey(name: 'LocationTypeText') String? locationTypeText,
      @JsonKey(name: 'CoordinatesX') double? coordinatesX,
      @JsonKey(name: 'CoordinatesY') double? coordinatesY,
      @JsonKey(name: 'CreatedDate') DateTime? createdDate,
      @JsonKey(name: 'CreatedBy') String? createdBy,
      @JsonKey(name: 'UpdatedDate') DateTime? updatedDate,
      @JsonKey(name: 'UpdatedBy') String? updatedBy,
      @JsonKey(name: 'STT') int? stt,
      @JsonKey(name: 'IsDeleted') Object? isDeleted});
}

/// @nodoc
class _$ProductLookupLocationCopyWithImpl<$Res,
        $Val extends ProductLookupLocation>
    implements $ProductLookupLocationCopyWith<$Res> {
  _$ProductLookupLocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? warehouseId = freezed,
    Object? warehouseType = freezed,
    Object? rackId = freezed,
    Object? rackCode = freezed,
    Object? rackName = freezed,
    Object? shelfId = freezed,
    Object? shelfCode = freezed,
    Object? shelfName = freezed,
    Object? locationCode = freezed,
    Object? locationName = freezed,
    Object? oldLocationName = freezed,
    Object? fullPathText = freezed,
    Object? locationCodeDisplay = freezed,
    Object? rawLocationCode = freezed,
    Object? eInkCode = freezed,
    Object? locationType = freezed,
    Object? locationTypeText = freezed,
    Object? coordinatesX = freezed,
    Object? coordinatesY = freezed,
    Object? createdDate = freezed,
    Object? createdBy = freezed,
    Object? updatedDate = freezed,
    Object? updatedBy = freezed,
    Object? stt = freezed,
    Object? isDeleted = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseType: freezed == warehouseType
          ? _value.warehouseType
          : warehouseType // ignore: cast_nullable_to_non_nullable
              as int?,
      rackId: freezed == rackId
          ? _value.rackId
          : rackId // ignore: cast_nullable_to_non_nullable
              as int?,
      rackCode: freezed == rackCode
          ? _value.rackCode
          : rackCode // ignore: cast_nullable_to_non_nullable
              as String?,
      rackName: freezed == rackName
          ? _value.rackName
          : rackName // ignore: cast_nullable_to_non_nullable
              as String?,
      shelfId: freezed == shelfId
          ? _value.shelfId
          : shelfId // ignore: cast_nullable_to_non_nullable
              as int?,
      shelfCode: freezed == shelfCode
          ? _value.shelfCode
          : shelfCode // ignore: cast_nullable_to_non_nullable
              as String?,
      shelfName: freezed == shelfName
          ? _value.shelfName
          : shelfName // ignore: cast_nullable_to_non_nullable
              as String?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      oldLocationName: freezed == oldLocationName
          ? _value.oldLocationName
          : oldLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      fullPathText: freezed == fullPathText
          ? _value.fullPathText
          : fullPathText // ignore: cast_nullable_to_non_nullable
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
      locationType: freezed == locationType
          ? _value.locationType
          : locationType // ignore: cast_nullable_to_non_nullable
              as int?,
      locationTypeText: freezed == locationTypeText
          ? _value.locationTypeText
          : locationTypeText // ignore: cast_nullable_to_non_nullable
              as String?,
      coordinatesX: freezed == coordinatesX
          ? _value.coordinatesX
          : coordinatesX // ignore: cast_nullable_to_non_nullable
              as double?,
      coordinatesY: freezed == coordinatesY
          ? _value.coordinatesY
          : coordinatesY // ignore: cast_nullable_to_non_nullable
              as double?,
      createdDate: freezed == createdDate
          ? _value.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedDate: freezed == updatedDate
          ? _value.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      stt: freezed == stt
          ? _value.stt
          : stt // ignore: cast_nullable_to_non_nullable
              as int?,
      isDeleted: freezed == isDeleted ? _value.isDeleted : isDeleted,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductLookupLocationImplCopyWith<$Res>
    implements $ProductLookupLocationCopyWith<$Res> {
  factory _$$ProductLookupLocationImplCopyWith(
          _$ProductLookupLocationImpl value,
          $Res Function(_$ProductLookupLocationImpl) then) =
      __$$ProductLookupLocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'WarehouseType') int? warehouseType,
      @JsonKey(name: 'RackID') int? rackId,
      @JsonKey(name: 'RackCode') String? rackCode,
      @JsonKey(name: 'RackName') String? rackName,
      @JsonKey(name: 'ShelfID') int? shelfId,
      @JsonKey(name: 'ShelfCode') String? shelfCode,
      @JsonKey(name: 'ShelfName') String? shelfName,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'OldLocationName') String? oldLocationName,
      @JsonKey(name: 'FullPathText') String? fullPathText,
      @JsonKey(name: 'LocationCodeDisplay') String? locationCodeDisplay,
      @JsonKey(name: 'RawLocationCode') String? rawLocationCode,
      @JsonKey(name: 'EInkCode') String? eInkCode,
      @JsonKey(name: 'LocationType') int? locationType,
      @JsonKey(name: 'LocationTypeText') String? locationTypeText,
      @JsonKey(name: 'CoordinatesX') double? coordinatesX,
      @JsonKey(name: 'CoordinatesY') double? coordinatesY,
      @JsonKey(name: 'CreatedDate') DateTime? createdDate,
      @JsonKey(name: 'CreatedBy') String? createdBy,
      @JsonKey(name: 'UpdatedDate') DateTime? updatedDate,
      @JsonKey(name: 'UpdatedBy') String? updatedBy,
      @JsonKey(name: 'STT') int? stt,
      @JsonKey(name: 'IsDeleted') Object? isDeleted});
}

/// @nodoc
class __$$ProductLookupLocationImplCopyWithImpl<$Res>
    extends _$ProductLookupLocationCopyWithImpl<$Res,
        _$ProductLookupLocationImpl>
    implements _$$ProductLookupLocationImplCopyWith<$Res> {
  __$$ProductLookupLocationImplCopyWithImpl(_$ProductLookupLocationImpl _value,
      $Res Function(_$ProductLookupLocationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? warehouseId = freezed,
    Object? warehouseType = freezed,
    Object? rackId = freezed,
    Object? rackCode = freezed,
    Object? rackName = freezed,
    Object? shelfId = freezed,
    Object? shelfCode = freezed,
    Object? shelfName = freezed,
    Object? locationCode = freezed,
    Object? locationName = freezed,
    Object? oldLocationName = freezed,
    Object? fullPathText = freezed,
    Object? locationCodeDisplay = freezed,
    Object? rawLocationCode = freezed,
    Object? eInkCode = freezed,
    Object? locationType = freezed,
    Object? locationTypeText = freezed,
    Object? coordinatesX = freezed,
    Object? coordinatesY = freezed,
    Object? createdDate = freezed,
    Object? createdBy = freezed,
    Object? updatedDate = freezed,
    Object? updatedBy = freezed,
    Object? stt = freezed,
    Object? isDeleted = freezed,
  }) {
    return _then(_$ProductLookupLocationImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseType: freezed == warehouseType
          ? _value.warehouseType
          : warehouseType // ignore: cast_nullable_to_non_nullable
              as int?,
      rackId: freezed == rackId
          ? _value.rackId
          : rackId // ignore: cast_nullable_to_non_nullable
              as int?,
      rackCode: freezed == rackCode
          ? _value.rackCode
          : rackCode // ignore: cast_nullable_to_non_nullable
              as String?,
      rackName: freezed == rackName
          ? _value.rackName
          : rackName // ignore: cast_nullable_to_non_nullable
              as String?,
      shelfId: freezed == shelfId
          ? _value.shelfId
          : shelfId // ignore: cast_nullable_to_non_nullable
              as int?,
      shelfCode: freezed == shelfCode
          ? _value.shelfCode
          : shelfCode // ignore: cast_nullable_to_non_nullable
              as String?,
      shelfName: freezed == shelfName
          ? _value.shelfName
          : shelfName // ignore: cast_nullable_to_non_nullable
              as String?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      oldLocationName: freezed == oldLocationName
          ? _value.oldLocationName
          : oldLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      fullPathText: freezed == fullPathText
          ? _value.fullPathText
          : fullPathText // ignore: cast_nullable_to_non_nullable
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
      locationType: freezed == locationType
          ? _value.locationType
          : locationType // ignore: cast_nullable_to_non_nullable
              as int?,
      locationTypeText: freezed == locationTypeText
          ? _value.locationTypeText
          : locationTypeText // ignore: cast_nullable_to_non_nullable
              as String?,
      coordinatesX: freezed == coordinatesX
          ? _value.coordinatesX
          : coordinatesX // ignore: cast_nullable_to_non_nullable
              as double?,
      coordinatesY: freezed == coordinatesY
          ? _value.coordinatesY
          : coordinatesY // ignore: cast_nullable_to_non_nullable
              as double?,
      createdDate: freezed == createdDate
          ? _value.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedDate: freezed == updatedDate
          ? _value.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      stt: freezed == stt
          ? _value.stt
          : stt // ignore: cast_nullable_to_non_nullable
              as int?,
      isDeleted: freezed == isDeleted ? _value.isDeleted : isDeleted,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductLookupLocationImpl implements _ProductLookupLocation {
  const _$ProductLookupLocationImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'WarehouseID') this.warehouseId,
      @JsonKey(name: 'WarehouseType') this.warehouseType,
      @JsonKey(name: 'RackID') this.rackId,
      @JsonKey(name: 'RackCode') this.rackCode,
      @JsonKey(name: 'RackName') this.rackName,
      @JsonKey(name: 'ShelfID') this.shelfId,
      @JsonKey(name: 'ShelfCode') this.shelfCode,
      @JsonKey(name: 'ShelfName') this.shelfName,
      @JsonKey(name: 'LocationCode') this.locationCode,
      @JsonKey(name: 'LocationName') this.locationName,
      @JsonKey(name: 'OldLocationName') this.oldLocationName,
      @JsonKey(name: 'FullPathText') this.fullPathText,
      @JsonKey(name: 'LocationCodeDisplay') this.locationCodeDisplay,
      @JsonKey(name: 'RawLocationCode') this.rawLocationCode,
      @JsonKey(name: 'EInkCode') this.eInkCode,
      @JsonKey(name: 'LocationType') this.locationType,
      @JsonKey(name: 'LocationTypeText') this.locationTypeText,
      @JsonKey(name: 'CoordinatesX') this.coordinatesX,
      @JsonKey(name: 'CoordinatesY') this.coordinatesY,
      @JsonKey(name: 'CreatedDate') this.createdDate,
      @JsonKey(name: 'CreatedBy') this.createdBy,
      @JsonKey(name: 'UpdatedDate') this.updatedDate,
      @JsonKey(name: 'UpdatedBy') this.updatedBy,
      @JsonKey(name: 'STT') this.stt,
      @JsonKey(name: 'IsDeleted') this.isDeleted});

  factory _$ProductLookupLocationImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductLookupLocationImplFromJson(json);

  /// Id vị trí.
  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Id kho.
  @override
  @JsonKey(name: 'WarehouseID')
  final int? warehouseId;

  /// Loại kho (1 = kho demo, 2 = kho AGV).
  @override
  @JsonKey(name: 'WarehouseType')
  final int? warehouseType;

  /// Id kệ chứa vị trí.
  @override
  @JsonKey(name: 'RackID')
  final int? rackId;

  /// Mã kệ chứa vị trí.
  @override
  @JsonKey(name: 'RackCode')
  final String? rackCode;

  /// Tên kệ chứa vị trí.
  @override
  @JsonKey(name: 'RackName')
  final String? rackName;

  /// Id giá chứa vị trí.
  @override
  @JsonKey(name: 'ShelfID')
  final int? shelfId;

  /// Mã giá chứa vị trí.
  @override
  @JsonKey(name: 'ShelfCode')
  final String? shelfCode;

  /// Tên giá chứa vị trí.
  @override
  @JsonKey(name: 'ShelfName')
  final String? shelfName;

  /// Mã vị trí (vd. `K9.T3.VT3`).
  @override
  @JsonKey(name: 'LocationCode')
  final String? locationCode;

  /// Tên vị trí đầy đủ (vd. `Kệ 9 - Tầng 3 - Vị trí 3`).
  @override
  @JsonKey(name: 'LocationName')
  final String? locationName;

  /// Tên vị trí cũ (trước khi đổi mã vị trí).
  @override
  @JsonKey(name: 'OldLocationName')
  final String? oldLocationName;

  /// Đường dẫn phân cấp (vd. `K9 > K9.T3 > K9.T3.VT3`).
  @override
  @JsonKey(name: 'FullPathText')
  final String? fullPathText;

  /// Mã vị trị hiển thị.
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

  /// Loại vị trí (số).
  @override
  @JsonKey(name: 'LocationType')
  final int? locationType;

  /// Loại vị trị (nhãn).
  @override
  @JsonKey(name: 'LocationTypeText')
  final String? locationTypeText;

  /// Tọa độ X trên sơ đồ kho.
  @override
  @JsonKey(name: 'CoordinatesX')
  final double? coordinatesX;

  /// Tọa độ Y trên sơ đồ kho.
  @override
  @JsonKey(name: 'CoordinatesY')
  final double? coordinatesY;

  /// Ngày tạo bản ghi.
  @override
  @JsonKey(name: 'CreatedDate')
  final DateTime? createdDate;

  /// Người tạo bản ghi.
  @override
  @JsonKey(name: 'CreatedBy')
  final String? createdBy;

  /// Ngày cập nhật bản ghi.
  @override
  @JsonKey(name: 'UpdatedDate')
  final DateTime? updatedDate;

  /// Người cập nhật bản ghi.
  @override
  @JsonKey(name: 'UpdatedBy')
  final String? updatedBy;

  /// Thứ tự hiển thị.
  @override
  @JsonKey(name: 'STT')
  final int? stt;

  /// Đã bị xoá hay chưa (server có thể trả `true` hoặc `1`).
  @override
  @JsonKey(name: 'IsDeleted')
  final Object? isDeleted;

  @override
  String toString() {
    return 'ProductLookupLocation(id: $id, warehouseId: $warehouseId, warehouseType: $warehouseType, rackId: $rackId, rackCode: $rackCode, rackName: $rackName, shelfId: $shelfId, shelfCode: $shelfCode, shelfName: $shelfName, locationCode: $locationCode, locationName: $locationName, oldLocationName: $oldLocationName, fullPathText: $fullPathText, locationCodeDisplay: $locationCodeDisplay, rawLocationCode: $rawLocationCode, eInkCode: $eInkCode, locationType: $locationType, locationTypeText: $locationTypeText, coordinatesX: $coordinatesX, coordinatesY: $coordinatesY, createdDate: $createdDate, createdBy: $createdBy, updatedDate: $updatedDate, updatedBy: $updatedBy, stt: $stt, isDeleted: $isDeleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductLookupLocationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            (identical(other.warehouseType, warehouseType) ||
                other.warehouseType == warehouseType) &&
            (identical(other.rackId, rackId) || other.rackId == rackId) &&
            (identical(other.rackCode, rackCode) ||
                other.rackCode == rackCode) &&
            (identical(other.rackName, rackName) ||
                other.rackName == rackName) &&
            (identical(other.shelfId, shelfId) || other.shelfId == shelfId) &&
            (identical(other.shelfCode, shelfCode) ||
                other.shelfCode == shelfCode) &&
            (identical(other.shelfName, shelfName) ||
                other.shelfName == shelfName) &&
            (identical(other.locationCode, locationCode) ||
                other.locationCode == locationCode) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.oldLocationName, oldLocationName) ||
                other.oldLocationName == oldLocationName) &&
            (identical(other.fullPathText, fullPathText) ||
                other.fullPathText == fullPathText) &&
            (identical(other.locationCodeDisplay, locationCodeDisplay) ||
                other.locationCodeDisplay == locationCodeDisplay) &&
            (identical(other.rawLocationCode, rawLocationCode) ||
                other.rawLocationCode == rawLocationCode) &&
            (identical(other.eInkCode, eInkCode) ||
                other.eInkCode == eInkCode) &&
            (identical(other.locationType, locationType) ||
                other.locationType == locationType) &&
            (identical(other.locationTypeText, locationTypeText) ||
                other.locationTypeText == locationTypeText) &&
            (identical(other.coordinatesX, coordinatesX) ||
                other.coordinatesX == coordinatesX) &&
            (identical(other.coordinatesY, coordinatesY) ||
                other.coordinatesY == coordinatesY) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.stt, stt) || other.stt == stt) &&
            const DeepCollectionEquality().equals(other.isDeleted, isDeleted));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        warehouseId,
        warehouseType,
        rackId,
        rackCode,
        rackName,
        shelfId,
        shelfCode,
        shelfName,
        locationCode,
        locationName,
        oldLocationName,
        fullPathText,
        locationCodeDisplay,
        rawLocationCode,
        eInkCode,
        locationType,
        locationTypeText,
        coordinatesX,
        coordinatesY,
        createdDate,
        createdBy,
        updatedDate,
        updatedBy,
        stt,
        const DeepCollectionEquality().hash(isDeleted)
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductLookupLocationImplCopyWith<_$ProductLookupLocationImpl>
      get copyWith => __$$ProductLookupLocationImplCopyWithImpl<
          _$ProductLookupLocationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductLookupLocationImplToJson(
      this,
    );
  }
}

abstract class _ProductLookupLocation implements ProductLookupLocation {
  const factory _ProductLookupLocation(
      {@JsonKey(name: 'ID') final int? id,
      @JsonKey(name: 'WarehouseID') final int? warehouseId,
      @JsonKey(name: 'WarehouseType') final int? warehouseType,
      @JsonKey(name: 'RackID') final int? rackId,
      @JsonKey(name: 'RackCode') final String? rackCode,
      @JsonKey(name: 'RackName') final String? rackName,
      @JsonKey(name: 'ShelfID') final int? shelfId,
      @JsonKey(name: 'ShelfCode') final String? shelfCode,
      @JsonKey(name: 'ShelfName') final String? shelfName,
      @JsonKey(name: 'LocationCode') final String? locationCode,
      @JsonKey(name: 'LocationName') final String? locationName,
      @JsonKey(name: 'OldLocationName') final String? oldLocationName,
      @JsonKey(name: 'FullPathText') final String? fullPathText,
      @JsonKey(name: 'LocationCodeDisplay') final String? locationCodeDisplay,
      @JsonKey(name: 'RawLocationCode') final String? rawLocationCode,
      @JsonKey(name: 'EInkCode') final String? eInkCode,
      @JsonKey(name: 'LocationType') final int? locationType,
      @JsonKey(name: 'LocationTypeText') final String? locationTypeText,
      @JsonKey(name: 'CoordinatesX') final double? coordinatesX,
      @JsonKey(name: 'CoordinatesY') final double? coordinatesY,
      @JsonKey(name: 'CreatedDate') final DateTime? createdDate,
      @JsonKey(name: 'CreatedBy') final String? createdBy,
      @JsonKey(name: 'UpdatedDate') final DateTime? updatedDate,
      @JsonKey(name: 'UpdatedBy') final String? updatedBy,
      @JsonKey(name: 'STT') final int? stt,
      @JsonKey(name: 'IsDeleted')
      final Object? isDeleted}) = _$ProductLookupLocationImpl;

  factory _ProductLookupLocation.fromJson(Map<String, dynamic> json) =
      _$ProductLookupLocationImpl.fromJson;

  @override

  /// Id vị trí.
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId;
  @override

  /// Loại kho (1 = kho demo, 2 = kho AGV).
  @JsonKey(name: 'WarehouseType')
  int? get warehouseType;
  @override

  /// Id kệ chứa vị trí.
  @JsonKey(name: 'RackID')
  int? get rackId;
  @override

  /// Mã kệ chứa vị trí.
  @JsonKey(name: 'RackCode')
  String? get rackCode;
  @override

  /// Tên kệ chứa vị trí.
  @JsonKey(name: 'RackName')
  String? get rackName;
  @override

  /// Id giá chứa vị trí.
  @JsonKey(name: 'ShelfID')
  int? get shelfId;
  @override

  /// Mã giá chứa vị trí.
  @JsonKey(name: 'ShelfCode')
  String? get shelfCode;
  @override

  /// Tên giá chứa vị trí.
  @JsonKey(name: 'ShelfName')
  String? get shelfName;
  @override

  /// Mã vị trí (vd. `K9.T3.VT3`).
  @JsonKey(name: 'LocationCode')
  String? get locationCode;
  @override

  /// Tên vị trí đầy đủ (vd. `Kệ 9 - Tầng 3 - Vị trí 3`).
  @JsonKey(name: 'LocationName')
  String? get locationName;
  @override

  /// Tên vị trí cũ (trước khi đổi mã vị trí).
  @JsonKey(name: 'OldLocationName')
  String? get oldLocationName;
  @override

  /// Đường dẫn phân cấp (vd. `K9 > K9.T3 > K9.T3.VT3`).
  @JsonKey(name: 'FullPathText')
  String? get fullPathText;
  @override

  /// Mã vị trị hiển thị.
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

  /// Loại vị trí (số).
  @JsonKey(name: 'LocationType')
  int? get locationType;
  @override

  /// Loại vị trị (nhãn).
  @JsonKey(name: 'LocationTypeText')
  String? get locationTypeText;
  @override

  /// Tọa độ X trên sơ đồ kho.
  @JsonKey(name: 'CoordinatesX')
  double? get coordinatesX;
  @override

  /// Tọa độ Y trên sơ đồ kho.
  @JsonKey(name: 'CoordinatesY')
  double? get coordinatesY;
  @override

  /// Ngày tạo bản ghi.
  @JsonKey(name: 'CreatedDate')
  DateTime? get createdDate;
  @override

  /// Người tạo bản ghi.
  @JsonKey(name: 'CreatedBy')
  String? get createdBy;
  @override

  /// Ngày cập nhật bản ghi.
  @JsonKey(name: 'UpdatedDate')
  DateTime? get updatedDate;
  @override

  /// Người cập nhật bản ghi.
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy;
  @override

  /// Thứ tự hiển thị.
  @JsonKey(name: 'STT')
  int? get stt;
  @override

  /// Đã bị xoá hay chưa (server có thể trả `true` hoặc `1`).
  @JsonKey(name: 'IsDeleted')
  Object? get isDeleted;
  @override
  @JsonKey(ignore: true)
  _$$ProductLookupLocationImplCopyWith<_$ProductLookupLocationImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ProductLookupItem _$ProductLookupItemFromJson(Map<String, dynamic> json) {
  return _ProductLookupItem.fromJson(json);
}

/// @nodoc
mixin _$ProductLookupItem {
  /// Id bản ghi liên kết sản phẩm ↔ vị trí.
  @JsonKey(name: 'LinkID')
  int? get linkId => throw _privateConstructorUsedError;

  /// Id sản phẩm RTC.
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Id mã QR sản phẩm.
  @JsonKey(name: 'ProductRTCQRCodeID')
  int? get productRtcQrCodeId => throw _privateConstructorUsedError;

  /// Mã QR sản phẩm.
  @JsonKey(name: 'ProductQRCode')
  String? get productQrCode => throw _privateConstructorUsedError;

  /// Trạng thái mã QR (1 = trong kho).
  @JsonKey(name: 'QRStatus')
  int? get qrStatus => throw _privateConstructorUsedError;

  /// Nhãn trạng thái mã QR (vd. `Trong kho`).
  @JsonKey(name: 'QRStatusText')
  String? get qrStatusText => throw _privateConstructorUsedError;

  /// Mã sản phẩm.
  @JsonKey(name: 'ProductCode')
  String? get productCode => throw _privateConstructorUsedError;

  /// Tên sản phẩm.
  @JsonKey(name: 'ProductName')
  String? get productName => throw _privateConstructorUsedError;

  /// Mã nội bộ sản phẩm.
  @JsonKey(name: 'ProductCodeRTC')
  String? get productCodeRtc => throw _privateConstructorUsedError;

  /// Mã nhóm sản phẩm (vd. `N9`).
  @JsonKey(name: 'ProductGroupNo')
  String? get productGroupNo => throw _privateConstructorUsedError;

  /// Tên nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName => throw _privateConstructorUsedError;

  /// Nhà sản xuất.
  @JsonKey(name: 'Maker')
  String? get maker => throw _privateConstructorUsedError;

  /// Tên hãng / đơn vị sản xuất (fallback cho [maker]).
  @JsonKey(name: 'FirmName')
  String? get firmName => throw _privateConstructorUsedError;

  /// Mã serial hệ thống (vd. `313200124`).
  @JsonKey(name: 'Serial')
  String? get serial => throw _privateConstructorUsedError;

  /// Số serial.
  @JsonKey(name: 'SerialNumber')
  String? get serialNumber => throw _privateConstructorUsedError;

  /// Đơn vị tính (vd. `PCS`).
  @JsonKey(name: 'UnitCountName')
  String? get unitCountName => throw _privateConstructorUsedError;

  /// Ghi chú của sản phẩm.
  @JsonKey(name: 'Note')
  String? get note => throw _privateConstructorUsedError;

  /// Số lượng tổng của bản ghi.
  @JsonKey(name: 'Number')
  double? get number => throw _privateConstructorUsedError;

  /// Số lượng đang có trong kho.
  @JsonKey(name: 'NumberInStore')
  double? get numberInStore => throw _privateConstructorUsedError;

  /// Đang được khách mượn hay không.
  @JsonKey(name: 'BorrowCustomer')
  bool? get borrowCustomer => throw _privateConstructorUsedError;

  /// Ngày tạo bản ghi (ISO).
  @JsonKey(name: 'CreateDate')
  DateTime? get createDate => throw _privateConstructorUsedError;

  /// Id nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupRTCID')
  int? get productGroupRtcId => throw _privateConstructorUsedError;

  /// Id hãng / đơn vị sản xuất.
  @JsonKey(name: 'FirmID')
  int? get firmId => throw _privateConstructorUsedError;

  /// Id đơn vị tính.
  @JsonKey(name: 'UnitCountID')
  int? get unitCountId => throw _privateConstructorUsedError;

  /// Toàn bộ vị trí đang gán cho mã QR này.
  @JsonKey(name: 'AllLocations')
  String? get allLocations => throw _privateConstructorUsedError;

  /// Tên vị trí cũ (trước khi đổi mã vị trí).
  @JsonKey(name: 'OldLocationName')
  String? get oldLocationName => throw _privateConstructorUsedError;

  /// Loại vị trí (số).
  @JsonKey(name: 'LocationType')
  int? get locationType => throw _privateConstructorUsedError;

  /// Part number.
  @JsonKey(name: 'PartNumber')
  String? get partNumber => throw _privateConstructorUsedError;

  /// Id kệ.
  @JsonKey(name: 'RackID')
  int? get rackId => throw _privateConstructorUsedError;

  /// Mã kệ.
  @JsonKey(name: 'RackCode')
  String? get rackCode => throw _privateConstructorUsedError;

  /// Tên kệ.
  @JsonKey(name: 'RackName')
  String? get rackName => throw _privateConstructorUsedError;

  /// Id giá.
  @JsonKey(name: 'ShelfID')
  int? get shelfId => throw _privateConstructorUsedError;

  /// Mã giá.
  @JsonKey(name: 'ShelfCode')
  String? get shelfCode => throw _privateConstructorUsedError;

  /// Tên giá.
  @JsonKey(name: 'ShelfName')
  String? get shelfName => throw _privateConstructorUsedError;

  /// Id vị trí.
  @JsonKey(name: 'ProductLocationID')
  int? get productLocationId => throw _privateConstructorUsedError;

  /// Mã vị trí.
  @JsonKey(name: 'LocationCode')
  String? get locationCode => throw _privateConstructorUsedError;

  /// Tên vị trí.
  @JsonKey(name: 'LocationName')
  String? get locationName => throw _privateConstructorUsedError;

  /// Địa chỉ lưu kho (ô lưu trữ).
  @JsonKey(name: 'AddressBox')
  String? get addressBox => throw _privateConstructorUsedError;

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductLookupItemCopyWith<ProductLookupItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductLookupItemCopyWith<$Res> {
  factory $ProductLookupItemCopyWith(
          ProductLookupItem value, $Res Function(ProductLookupItem) then) =
      _$ProductLookupItemCopyWithImpl<$Res, ProductLookupItem>;
  @useResult
  $Res call(
      {@JsonKey(name: 'LinkID') int? linkId,
      @JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'ProductRTCQRCodeID') int? productRtcQrCodeId,
      @JsonKey(name: 'ProductQRCode') String? productQrCode,
      @JsonKey(name: 'QRStatus') int? qrStatus,
      @JsonKey(name: 'QRStatusText') String? qrStatusText,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'ProductCodeRTC') String? productCodeRtc,
      @JsonKey(name: 'ProductGroupNo') String? productGroupNo,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'Maker') String? maker,
      @JsonKey(name: 'FirmName') String? firmName,
      @JsonKey(name: 'Serial') String? serial,
      @JsonKey(name: 'SerialNumber') String? serialNumber,
      @JsonKey(name: 'UnitCountName') String? unitCountName,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'Number') double? number,
      @JsonKey(name: 'NumberInStore') double? numberInStore,
      @JsonKey(name: 'BorrowCustomer') bool? borrowCustomer,
      @JsonKey(name: 'CreateDate') DateTime? createDate,
      @JsonKey(name: 'ProductGroupRTCID') int? productGroupRtcId,
      @JsonKey(name: 'FirmID') int? firmId,
      @JsonKey(name: 'UnitCountID') int? unitCountId,
      @JsonKey(name: 'AllLocations') String? allLocations,
      @JsonKey(name: 'OldLocationName') String? oldLocationName,
      @JsonKey(name: 'LocationType') int? locationType,
      @JsonKey(name: 'PartNumber') String? partNumber,
      @JsonKey(name: 'RackID') int? rackId,
      @JsonKey(name: 'RackCode') String? rackCode,
      @JsonKey(name: 'RackName') String? rackName,
      @JsonKey(name: 'ShelfID') int? shelfId,
      @JsonKey(name: 'ShelfCode') String? shelfCode,
      @JsonKey(name: 'ShelfName') String? shelfName,
      @JsonKey(name: 'ProductLocationID') int? productLocationId,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'WarehouseID') int? warehouseId});
}

/// @nodoc
class _$ProductLookupItemCopyWithImpl<$Res, $Val extends ProductLookupItem>
    implements $ProductLookupItemCopyWith<$Res> {
  _$ProductLookupItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? linkId = freezed,
    Object? id = freezed,
    Object? productRtcQrCodeId = freezed,
    Object? productQrCode = freezed,
    Object? qrStatus = freezed,
    Object? qrStatusText = freezed,
    Object? productCode = freezed,
    Object? productName = freezed,
    Object? productCodeRtc = freezed,
    Object? productGroupNo = freezed,
    Object? productGroupName = freezed,
    Object? maker = freezed,
    Object? firmName = freezed,
    Object? serial = freezed,
    Object? serialNumber = freezed,
    Object? unitCountName = freezed,
    Object? note = freezed,
    Object? number = freezed,
    Object? numberInStore = freezed,
    Object? borrowCustomer = freezed,
    Object? createDate = freezed,
    Object? productGroupRtcId = freezed,
    Object? firmId = freezed,
    Object? unitCountId = freezed,
    Object? allLocations = freezed,
    Object? oldLocationName = freezed,
    Object? locationType = freezed,
    Object? partNumber = freezed,
    Object? rackId = freezed,
    Object? rackCode = freezed,
    Object? rackName = freezed,
    Object? shelfId = freezed,
    Object? shelfCode = freezed,
    Object? shelfName = freezed,
    Object? productLocationId = freezed,
    Object? locationCode = freezed,
    Object? locationName = freezed,
    Object? addressBox = freezed,
    Object? warehouseId = freezed,
  }) {
    return _then(_value.copyWith(
      linkId: freezed == linkId
          ? _value.linkId
          : linkId // ignore: cast_nullable_to_non_nullable
              as int?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      productRtcQrCodeId: freezed == productRtcQrCodeId
          ? _value.productRtcQrCodeId
          : productRtcQrCodeId // ignore: cast_nullable_to_non_nullable
              as int?,
      productQrCode: freezed == productQrCode
          ? _value.productQrCode
          : productQrCode // ignore: cast_nullable_to_non_nullable
              as String?,
      qrStatus: freezed == qrStatus
          ? _value.qrStatus
          : qrStatus // ignore: cast_nullable_to_non_nullable
              as int?,
      qrStatusText: freezed == qrStatusText
          ? _value.qrStatusText
          : qrStatusText // ignore: cast_nullable_to_non_nullable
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
      productGroupNo: freezed == productGroupNo
          ? _value.productGroupNo
          : productGroupNo // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      maker: freezed == maker
          ? _value.maker
          : maker // ignore: cast_nullable_to_non_nullable
              as String?,
      firmName: freezed == firmName
          ? _value.firmName
          : firmName // ignore: cast_nullable_to_non_nullable
              as String?,
      serial: freezed == serial
          ? _value.serial
          : serial // ignore: cast_nullable_to_non_nullable
              as String?,
      serialNumber: freezed == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      unitCountName: freezed == unitCountName
          ? _value.unitCountName
          : unitCountName // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      number: freezed == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as double?,
      numberInStore: freezed == numberInStore
          ? _value.numberInStore
          : numberInStore // ignore: cast_nullable_to_non_nullable
              as double?,
      borrowCustomer: freezed == borrowCustomer
          ? _value.borrowCustomer
          : borrowCustomer // ignore: cast_nullable_to_non_nullable
              as bool?,
      createDate: freezed == createDate
          ? _value.createDate
          : createDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      productGroupRtcId: freezed == productGroupRtcId
          ? _value.productGroupRtcId
          : productGroupRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      firmId: freezed == firmId
          ? _value.firmId
          : firmId // ignore: cast_nullable_to_non_nullable
              as int?,
      unitCountId: freezed == unitCountId
          ? _value.unitCountId
          : unitCountId // ignore: cast_nullable_to_non_nullable
              as int?,
      allLocations: freezed == allLocations
          ? _value.allLocations
          : allLocations // ignore: cast_nullable_to_non_nullable
              as String?,
      oldLocationName: freezed == oldLocationName
          ? _value.oldLocationName
          : oldLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      locationType: freezed == locationType
          ? _value.locationType
          : locationType // ignore: cast_nullable_to_non_nullable
              as int?,
      partNumber: freezed == partNumber
          ? _value.partNumber
          : partNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      rackId: freezed == rackId
          ? _value.rackId
          : rackId // ignore: cast_nullable_to_non_nullable
              as int?,
      rackCode: freezed == rackCode
          ? _value.rackCode
          : rackCode // ignore: cast_nullable_to_non_nullable
              as String?,
      rackName: freezed == rackName
          ? _value.rackName
          : rackName // ignore: cast_nullable_to_non_nullable
              as String?,
      shelfId: freezed == shelfId
          ? _value.shelfId
          : shelfId // ignore: cast_nullable_to_non_nullable
              as int?,
      shelfCode: freezed == shelfCode
          ? _value.shelfCode
          : shelfCode // ignore: cast_nullable_to_non_nullable
              as String?,
      shelfName: freezed == shelfName
          ? _value.shelfName
          : shelfName // ignore: cast_nullable_to_non_nullable
              as String?,
      productLocationId: freezed == productLocationId
          ? _value.productLocationId
          : productLocationId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      addressBox: freezed == addressBox
          ? _value.addressBox
          : addressBox // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductLookupItemImplCopyWith<$Res>
    implements $ProductLookupItemCopyWith<$Res> {
  factory _$$ProductLookupItemImplCopyWith(_$ProductLookupItemImpl value,
          $Res Function(_$ProductLookupItemImpl) then) =
      __$$ProductLookupItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'LinkID') int? linkId,
      @JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'ProductRTCQRCodeID') int? productRtcQrCodeId,
      @JsonKey(name: 'ProductQRCode') String? productQrCode,
      @JsonKey(name: 'QRStatus') int? qrStatus,
      @JsonKey(name: 'QRStatusText') String? qrStatusText,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'ProductCodeRTC') String? productCodeRtc,
      @JsonKey(name: 'ProductGroupNo') String? productGroupNo,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'Maker') String? maker,
      @JsonKey(name: 'FirmName') String? firmName,
      @JsonKey(name: 'Serial') String? serial,
      @JsonKey(name: 'SerialNumber') String? serialNumber,
      @JsonKey(name: 'UnitCountName') String? unitCountName,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'Number') double? number,
      @JsonKey(name: 'NumberInStore') double? numberInStore,
      @JsonKey(name: 'BorrowCustomer') bool? borrowCustomer,
      @JsonKey(name: 'CreateDate') DateTime? createDate,
      @JsonKey(name: 'ProductGroupRTCID') int? productGroupRtcId,
      @JsonKey(name: 'FirmID') int? firmId,
      @JsonKey(name: 'UnitCountID') int? unitCountId,
      @JsonKey(name: 'AllLocations') String? allLocations,
      @JsonKey(name: 'OldLocationName') String? oldLocationName,
      @JsonKey(name: 'LocationType') int? locationType,
      @JsonKey(name: 'PartNumber') String? partNumber,
      @JsonKey(name: 'RackID') int? rackId,
      @JsonKey(name: 'RackCode') String? rackCode,
      @JsonKey(name: 'RackName') String? rackName,
      @JsonKey(name: 'ShelfID') int? shelfId,
      @JsonKey(name: 'ShelfCode') String? shelfCode,
      @JsonKey(name: 'ShelfName') String? shelfName,
      @JsonKey(name: 'ProductLocationID') int? productLocationId,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'WarehouseID') int? warehouseId});
}

/// @nodoc
class __$$ProductLookupItemImplCopyWithImpl<$Res>
    extends _$ProductLookupItemCopyWithImpl<$Res, _$ProductLookupItemImpl>
    implements _$$ProductLookupItemImplCopyWith<$Res> {
  __$$ProductLookupItemImplCopyWithImpl(_$ProductLookupItemImpl _value,
      $Res Function(_$ProductLookupItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? linkId = freezed,
    Object? id = freezed,
    Object? productRtcQrCodeId = freezed,
    Object? productQrCode = freezed,
    Object? qrStatus = freezed,
    Object? qrStatusText = freezed,
    Object? productCode = freezed,
    Object? productName = freezed,
    Object? productCodeRtc = freezed,
    Object? productGroupNo = freezed,
    Object? productGroupName = freezed,
    Object? maker = freezed,
    Object? firmName = freezed,
    Object? serial = freezed,
    Object? serialNumber = freezed,
    Object? unitCountName = freezed,
    Object? note = freezed,
    Object? number = freezed,
    Object? numberInStore = freezed,
    Object? borrowCustomer = freezed,
    Object? createDate = freezed,
    Object? productGroupRtcId = freezed,
    Object? firmId = freezed,
    Object? unitCountId = freezed,
    Object? allLocations = freezed,
    Object? oldLocationName = freezed,
    Object? locationType = freezed,
    Object? partNumber = freezed,
    Object? rackId = freezed,
    Object? rackCode = freezed,
    Object? rackName = freezed,
    Object? shelfId = freezed,
    Object? shelfCode = freezed,
    Object? shelfName = freezed,
    Object? productLocationId = freezed,
    Object? locationCode = freezed,
    Object? locationName = freezed,
    Object? addressBox = freezed,
    Object? warehouseId = freezed,
  }) {
    return _then(_$ProductLookupItemImpl(
      linkId: freezed == linkId
          ? _value.linkId
          : linkId // ignore: cast_nullable_to_non_nullable
              as int?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      productRtcQrCodeId: freezed == productRtcQrCodeId
          ? _value.productRtcQrCodeId
          : productRtcQrCodeId // ignore: cast_nullable_to_non_nullable
              as int?,
      productQrCode: freezed == productQrCode
          ? _value.productQrCode
          : productQrCode // ignore: cast_nullable_to_non_nullable
              as String?,
      qrStatus: freezed == qrStatus
          ? _value.qrStatus
          : qrStatus // ignore: cast_nullable_to_non_nullable
              as int?,
      qrStatusText: freezed == qrStatusText
          ? _value.qrStatusText
          : qrStatusText // ignore: cast_nullable_to_non_nullable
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
      productGroupNo: freezed == productGroupNo
          ? _value.productGroupNo
          : productGroupNo // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      maker: freezed == maker
          ? _value.maker
          : maker // ignore: cast_nullable_to_non_nullable
              as String?,
      firmName: freezed == firmName
          ? _value.firmName
          : firmName // ignore: cast_nullable_to_non_nullable
              as String?,
      serial: freezed == serial
          ? _value.serial
          : serial // ignore: cast_nullable_to_non_nullable
              as String?,
      serialNumber: freezed == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      unitCountName: freezed == unitCountName
          ? _value.unitCountName
          : unitCountName // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      number: freezed == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as double?,
      numberInStore: freezed == numberInStore
          ? _value.numberInStore
          : numberInStore // ignore: cast_nullable_to_non_nullable
              as double?,
      borrowCustomer: freezed == borrowCustomer
          ? _value.borrowCustomer
          : borrowCustomer // ignore: cast_nullable_to_non_nullable
              as bool?,
      createDate: freezed == createDate
          ? _value.createDate
          : createDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      productGroupRtcId: freezed == productGroupRtcId
          ? _value.productGroupRtcId
          : productGroupRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      firmId: freezed == firmId
          ? _value.firmId
          : firmId // ignore: cast_nullable_to_non_nullable
              as int?,
      unitCountId: freezed == unitCountId
          ? _value.unitCountId
          : unitCountId // ignore: cast_nullable_to_non_nullable
              as int?,
      allLocations: freezed == allLocations
          ? _value.allLocations
          : allLocations // ignore: cast_nullable_to_non_nullable
              as String?,
      oldLocationName: freezed == oldLocationName
          ? _value.oldLocationName
          : oldLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      locationType: freezed == locationType
          ? _value.locationType
          : locationType // ignore: cast_nullable_to_non_nullable
              as int?,
      partNumber: freezed == partNumber
          ? _value.partNumber
          : partNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      rackId: freezed == rackId
          ? _value.rackId
          : rackId // ignore: cast_nullable_to_non_nullable
              as int?,
      rackCode: freezed == rackCode
          ? _value.rackCode
          : rackCode // ignore: cast_nullable_to_non_nullable
              as String?,
      rackName: freezed == rackName
          ? _value.rackName
          : rackName // ignore: cast_nullable_to_non_nullable
              as String?,
      shelfId: freezed == shelfId
          ? _value.shelfId
          : shelfId // ignore: cast_nullable_to_non_nullable
              as int?,
      shelfCode: freezed == shelfCode
          ? _value.shelfCode
          : shelfCode // ignore: cast_nullable_to_non_nullable
              as String?,
      shelfName: freezed == shelfName
          ? _value.shelfName
          : shelfName // ignore: cast_nullable_to_non_nullable
              as String?,
      productLocationId: freezed == productLocationId
          ? _value.productLocationId
          : productLocationId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      addressBox: freezed == addressBox
          ? _value.addressBox
          : addressBox // ignore: cast_nullable_to_non_nullable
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
class _$ProductLookupItemImpl implements _ProductLookupItem {
  const _$ProductLookupItemImpl(
      {@JsonKey(name: 'LinkID') this.linkId,
      @JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'ProductRTCQRCodeID') this.productRtcQrCodeId,
      @JsonKey(name: 'ProductQRCode') this.productQrCode,
      @JsonKey(name: 'QRStatus') this.qrStatus,
      @JsonKey(name: 'QRStatusText') this.qrStatusText,
      @JsonKey(name: 'ProductCode') this.productCode,
      @JsonKey(name: 'ProductName') this.productName,
      @JsonKey(name: 'ProductCodeRTC') this.productCodeRtc,
      @JsonKey(name: 'ProductGroupNo') this.productGroupNo,
      @JsonKey(name: 'ProductGroupName') this.productGroupName,
      @JsonKey(name: 'Maker') this.maker,
      @JsonKey(name: 'FirmName') this.firmName,
      @JsonKey(name: 'Serial') this.serial,
      @JsonKey(name: 'SerialNumber') this.serialNumber,
      @JsonKey(name: 'UnitCountName') this.unitCountName,
      @JsonKey(name: 'Note') this.note,
      @JsonKey(name: 'Number') this.number,
      @JsonKey(name: 'NumberInStore') this.numberInStore,
      @JsonKey(name: 'BorrowCustomer') this.borrowCustomer,
      @JsonKey(name: 'CreateDate') this.createDate,
      @JsonKey(name: 'ProductGroupRTCID') this.productGroupRtcId,
      @JsonKey(name: 'FirmID') this.firmId,
      @JsonKey(name: 'UnitCountID') this.unitCountId,
      @JsonKey(name: 'AllLocations') this.allLocations,
      @JsonKey(name: 'OldLocationName') this.oldLocationName,
      @JsonKey(name: 'LocationType') this.locationType,
      @JsonKey(name: 'PartNumber') this.partNumber,
      @JsonKey(name: 'RackID') this.rackId,
      @JsonKey(name: 'RackCode') this.rackCode,
      @JsonKey(name: 'RackName') this.rackName,
      @JsonKey(name: 'ShelfID') this.shelfId,
      @JsonKey(name: 'ShelfCode') this.shelfCode,
      @JsonKey(name: 'ShelfName') this.shelfName,
      @JsonKey(name: 'ProductLocationID') this.productLocationId,
      @JsonKey(name: 'LocationCode') this.locationCode,
      @JsonKey(name: 'LocationName') this.locationName,
      @JsonKey(name: 'AddressBox') this.addressBox,
      @JsonKey(name: 'WarehouseID') this.warehouseId});

  factory _$ProductLookupItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductLookupItemImplFromJson(json);

  /// Id bản ghi liên kết sản phẩm ↔ vị trí.
  @override
  @JsonKey(name: 'LinkID')
  final int? linkId;

  /// Id sản phẩm RTC.
  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Id mã QR sản phẩm.
  @override
  @JsonKey(name: 'ProductRTCQRCodeID')
  final int? productRtcQrCodeId;

  /// Mã QR sản phẩm.
  @override
  @JsonKey(name: 'ProductQRCode')
  final String? productQrCode;

  /// Trạng thái mã QR (1 = trong kho).
  @override
  @JsonKey(name: 'QRStatus')
  final int? qrStatus;

  /// Nhãn trạng thái mã QR (vd. `Trong kho`).
  @override
  @JsonKey(name: 'QRStatusText')
  final String? qrStatusText;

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

  /// Mã nhóm sản phẩm (vd. `N9`).
  @override
  @JsonKey(name: 'ProductGroupNo')
  final String? productGroupNo;

  /// Tên nhóm sản phẩm.
  @override
  @JsonKey(name: 'ProductGroupName')
  final String? productGroupName;

  /// Nhà sản xuất.
  @override
  @JsonKey(name: 'Maker')
  final String? maker;

  /// Tên hãng / đơn vị sản xuất (fallback cho [maker]).
  @override
  @JsonKey(name: 'FirmName')
  final String? firmName;

  /// Mã serial hệ thống (vd. `313200124`).
  @override
  @JsonKey(name: 'Serial')
  final String? serial;

  /// Số serial.
  @override
  @JsonKey(name: 'SerialNumber')
  final String? serialNumber;

  /// Đơn vị tính (vd. `PCS`).
  @override
  @JsonKey(name: 'UnitCountName')
  final String? unitCountName;

  /// Ghi chú của sản phẩm.
  @override
  @JsonKey(name: 'Note')
  final String? note;

  /// Số lượng tổng của bản ghi.
  @override
  @JsonKey(name: 'Number')
  final double? number;

  /// Số lượng đang có trong kho.
  @override
  @JsonKey(name: 'NumberInStore')
  final double? numberInStore;

  /// Đang được khách mượn hay không.
  @override
  @JsonKey(name: 'BorrowCustomer')
  final bool? borrowCustomer;

  /// Ngày tạo bản ghi (ISO).
  @override
  @JsonKey(name: 'CreateDate')
  final DateTime? createDate;

  /// Id nhóm sản phẩm.
  @override
  @JsonKey(name: 'ProductGroupRTCID')
  final int? productGroupRtcId;

  /// Id hãng / đơn vị sản xuất.
  @override
  @JsonKey(name: 'FirmID')
  final int? firmId;

  /// Id đơn vị tính.
  @override
  @JsonKey(name: 'UnitCountID')
  final int? unitCountId;

  /// Toàn bộ vị trí đang gán cho mã QR này.
  @override
  @JsonKey(name: 'AllLocations')
  final String? allLocations;

  /// Tên vị trí cũ (trước khi đổi mã vị trí).
  @override
  @JsonKey(name: 'OldLocationName')
  final String? oldLocationName;

  /// Loại vị trí (số).
  @override
  @JsonKey(name: 'LocationType')
  final int? locationType;

  /// Part number.
  @override
  @JsonKey(name: 'PartNumber')
  final String? partNumber;

  /// Id kệ.
  @override
  @JsonKey(name: 'RackID')
  final int? rackId;

  /// Mã kệ.
  @override
  @JsonKey(name: 'RackCode')
  final String? rackCode;

  /// Tên kệ.
  @override
  @JsonKey(name: 'RackName')
  final String? rackName;

  /// Id giá.
  @override
  @JsonKey(name: 'ShelfID')
  final int? shelfId;

  /// Mã giá.
  @override
  @JsonKey(name: 'ShelfCode')
  final String? shelfCode;

  /// Tên giá.
  @override
  @JsonKey(name: 'ShelfName')
  final String? shelfName;

  /// Id vị trí.
  @override
  @JsonKey(name: 'ProductLocationID')
  final int? productLocationId;

  /// Mã vị trí.
  @override
  @JsonKey(name: 'LocationCode')
  final String? locationCode;

  /// Tên vị trí.
  @override
  @JsonKey(name: 'LocationName')
  final String? locationName;

  /// Địa chỉ lưu kho (ô lưu trữ).
  @override
  @JsonKey(name: 'AddressBox')
  final String? addressBox;

  /// Id kho.
  @override
  @JsonKey(name: 'WarehouseID')
  final int? warehouseId;

  @override
  String toString() {
    return 'ProductLookupItem(linkId: $linkId, id: $id, productRtcQrCodeId: $productRtcQrCodeId, productQrCode: $productQrCode, qrStatus: $qrStatus, qrStatusText: $qrStatusText, productCode: $productCode, productName: $productName, productCodeRtc: $productCodeRtc, productGroupNo: $productGroupNo, productGroupName: $productGroupName, maker: $maker, firmName: $firmName, serial: $serial, serialNumber: $serialNumber, unitCountName: $unitCountName, note: $note, number: $number, numberInStore: $numberInStore, borrowCustomer: $borrowCustomer, createDate: $createDate, productGroupRtcId: $productGroupRtcId, firmId: $firmId, unitCountId: $unitCountId, allLocations: $allLocations, oldLocationName: $oldLocationName, locationType: $locationType, partNumber: $partNumber, rackId: $rackId, rackCode: $rackCode, rackName: $rackName, shelfId: $shelfId, shelfCode: $shelfCode, shelfName: $shelfName, productLocationId: $productLocationId, locationCode: $locationCode, locationName: $locationName, addressBox: $addressBox, warehouseId: $warehouseId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductLookupItemImpl &&
            (identical(other.linkId, linkId) || other.linkId == linkId) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.productRtcQrCodeId, productRtcQrCodeId) ||
                other.productRtcQrCodeId == productRtcQrCodeId) &&
            (identical(other.productQrCode, productQrCode) ||
                other.productQrCode == productQrCode) &&
            (identical(other.qrStatus, qrStatus) ||
                other.qrStatus == qrStatus) &&
            (identical(other.qrStatusText, qrStatusText) ||
                other.qrStatusText == qrStatusText) &&
            (identical(other.productCode, productCode) ||
                other.productCode == productCode) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.productCodeRtc, productCodeRtc) ||
                other.productCodeRtc == productCodeRtc) &&
            (identical(other.productGroupNo, productGroupNo) ||
                other.productGroupNo == productGroupNo) &&
            (identical(other.productGroupName, productGroupName) ||
                other.productGroupName == productGroupName) &&
            (identical(other.maker, maker) || other.maker == maker) &&
            (identical(other.firmName, firmName) ||
                other.firmName == firmName) &&
            (identical(other.serial, serial) || other.serial == serial) &&
            (identical(other.serialNumber, serialNumber) ||
                other.serialNumber == serialNumber) &&
            (identical(other.unitCountName, unitCountName) ||
                other.unitCountName == unitCountName) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.numberInStore, numberInStore) ||
                other.numberInStore == numberInStore) &&
            (identical(other.borrowCustomer, borrowCustomer) ||
                other.borrowCustomer == borrowCustomer) &&
            (identical(other.createDate, createDate) ||
                other.createDate == createDate) &&
            (identical(other.productGroupRtcId, productGroupRtcId) ||
                other.productGroupRtcId == productGroupRtcId) &&
            (identical(other.firmId, firmId) || other.firmId == firmId) &&
            (identical(other.unitCountId, unitCountId) ||
                other.unitCountId == unitCountId) &&
            (identical(other.allLocations, allLocations) ||
                other.allLocations == allLocations) &&
            (identical(other.oldLocationName, oldLocationName) ||
                other.oldLocationName == oldLocationName) &&
            (identical(other.locationType, locationType) ||
                other.locationType == locationType) &&
            (identical(other.partNumber, partNumber) ||
                other.partNumber == partNumber) &&
            (identical(other.rackId, rackId) || other.rackId == rackId) &&
            (identical(other.rackCode, rackCode) ||
                other.rackCode == rackCode) &&
            (identical(other.rackName, rackName) ||
                other.rackName == rackName) &&
            (identical(other.shelfId, shelfId) || other.shelfId == shelfId) &&
            (identical(other.shelfCode, shelfCode) ||
                other.shelfCode == shelfCode) &&
            (identical(other.shelfName, shelfName) ||
                other.shelfName == shelfName) &&
            (identical(other.productLocationId, productLocationId) ||
                other.productLocationId == productLocationId) &&
            (identical(other.locationCode, locationCode) ||
                other.locationCode == locationCode) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.addressBox, addressBox) ||
                other.addressBox == addressBox) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        linkId,
        id,
        productRtcQrCodeId,
        productQrCode,
        qrStatus,
        qrStatusText,
        productCode,
        productName,
        productCodeRtc,
        productGroupNo,
        productGroupName,
        maker,
        firmName,
        serial,
        serialNumber,
        unitCountName,
        note,
        number,
        numberInStore,
        borrowCustomer,
        createDate,
        productGroupRtcId,
        firmId,
        unitCountId,
        allLocations,
        oldLocationName,
        locationType,
        partNumber,
        rackId,
        rackCode,
        rackName,
        shelfId,
        shelfCode,
        shelfName,
        productLocationId,
        locationCode,
        locationName,
        addressBox,
        warehouseId
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductLookupItemImplCopyWith<_$ProductLookupItemImpl> get copyWith =>
      __$$ProductLookupItemImplCopyWithImpl<_$ProductLookupItemImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductLookupItemImplToJson(
      this,
    );
  }
}

abstract class _ProductLookupItem implements ProductLookupItem {
  const factory _ProductLookupItem(
          {@JsonKey(name: 'LinkID') final int? linkId,
          @JsonKey(name: 'ID') final int? id,
          @JsonKey(name: 'ProductRTCQRCodeID') final int? productRtcQrCodeId,
          @JsonKey(name: 'ProductQRCode') final String? productQrCode,
          @JsonKey(name: 'QRStatus') final int? qrStatus,
          @JsonKey(name: 'QRStatusText') final String? qrStatusText,
          @JsonKey(name: 'ProductCode') final String? productCode,
          @JsonKey(name: 'ProductName') final String? productName,
          @JsonKey(name: 'ProductCodeRTC') final String? productCodeRtc,
          @JsonKey(name: 'ProductGroupNo') final String? productGroupNo,
          @JsonKey(name: 'ProductGroupName') final String? productGroupName,
          @JsonKey(name: 'Maker') final String? maker,
          @JsonKey(name: 'FirmName') final String? firmName,
          @JsonKey(name: 'Serial') final String? serial,
          @JsonKey(name: 'SerialNumber') final String? serialNumber,
          @JsonKey(name: 'UnitCountName') final String? unitCountName,
          @JsonKey(name: 'Note') final String? note,
          @JsonKey(name: 'Number') final double? number,
          @JsonKey(name: 'NumberInStore') final double? numberInStore,
          @JsonKey(name: 'BorrowCustomer') final bool? borrowCustomer,
          @JsonKey(name: 'CreateDate') final DateTime? createDate,
          @JsonKey(name: 'ProductGroupRTCID') final int? productGroupRtcId,
          @JsonKey(name: 'FirmID') final int? firmId,
          @JsonKey(name: 'UnitCountID') final int? unitCountId,
          @JsonKey(name: 'AllLocations') final String? allLocations,
          @JsonKey(name: 'OldLocationName') final String? oldLocationName,
          @JsonKey(name: 'LocationType') final int? locationType,
          @JsonKey(name: 'PartNumber') final String? partNumber,
          @JsonKey(name: 'RackID') final int? rackId,
          @JsonKey(name: 'RackCode') final String? rackCode,
          @JsonKey(name: 'RackName') final String? rackName,
          @JsonKey(name: 'ShelfID') final int? shelfId,
          @JsonKey(name: 'ShelfCode') final String? shelfCode,
          @JsonKey(name: 'ShelfName') final String? shelfName,
          @JsonKey(name: 'ProductLocationID') final int? productLocationId,
          @JsonKey(name: 'LocationCode') final String? locationCode,
          @JsonKey(name: 'LocationName') final String? locationName,
          @JsonKey(name: 'AddressBox') final String? addressBox,
          @JsonKey(name: 'WarehouseID') final int? warehouseId}) =
      _$ProductLookupItemImpl;

  factory _ProductLookupItem.fromJson(Map<String, dynamic> json) =
      _$ProductLookupItemImpl.fromJson;

  @override

  /// Id bản ghi liên kết sản phẩm ↔ vị trí.
  @JsonKey(name: 'LinkID')
  int? get linkId;
  @override

  /// Id sản phẩm RTC.
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Id mã QR sản phẩm.
  @JsonKey(name: 'ProductRTCQRCodeID')
  int? get productRtcQrCodeId;
  @override

  /// Mã QR sản phẩm.
  @JsonKey(name: 'ProductQRCode')
  String? get productQrCode;
  @override

  /// Trạng thái mã QR (1 = trong kho).
  @JsonKey(name: 'QRStatus')
  int? get qrStatus;
  @override

  /// Nhãn trạng thái mã QR (vd. `Trong kho`).
  @JsonKey(name: 'QRStatusText')
  String? get qrStatusText;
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

  /// Mã nhóm sản phẩm (vd. `N9`).
  @JsonKey(name: 'ProductGroupNo')
  String? get productGroupNo;
  @override

  /// Tên nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName;
  @override

  /// Nhà sản xuất.
  @JsonKey(name: 'Maker')
  String? get maker;
  @override

  /// Tên hãng / đơn vị sản xuất (fallback cho [maker]).
  @JsonKey(name: 'FirmName')
  String? get firmName;
  @override

  /// Mã serial hệ thống (vd. `313200124`).
  @JsonKey(name: 'Serial')
  String? get serial;
  @override

  /// Số serial.
  @JsonKey(name: 'SerialNumber')
  String? get serialNumber;
  @override

  /// Đơn vị tính (vd. `PCS`).
  @JsonKey(name: 'UnitCountName')
  String? get unitCountName;
  @override

  /// Ghi chú của sản phẩm.
  @JsonKey(name: 'Note')
  String? get note;
  @override

  /// Số lượng tổng của bản ghi.
  @JsonKey(name: 'Number')
  double? get number;
  @override

  /// Số lượng đang có trong kho.
  @JsonKey(name: 'NumberInStore')
  double? get numberInStore;
  @override

  /// Đang được khách mượn hay không.
  @JsonKey(name: 'BorrowCustomer')
  bool? get borrowCustomer;
  @override

  /// Ngày tạo bản ghi (ISO).
  @JsonKey(name: 'CreateDate')
  DateTime? get createDate;
  @override

  /// Id nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupRTCID')
  int? get productGroupRtcId;
  @override

  /// Id hãng / đơn vị sản xuất.
  @JsonKey(name: 'FirmID')
  int? get firmId;
  @override

  /// Id đơn vị tính.
  @JsonKey(name: 'UnitCountID')
  int? get unitCountId;
  @override

  /// Toàn bộ vị trí đang gán cho mã QR này.
  @JsonKey(name: 'AllLocations')
  String? get allLocations;
  @override

  /// Tên vị trí cũ (trước khi đổi mã vị trí).
  @JsonKey(name: 'OldLocationName')
  String? get oldLocationName;
  @override

  /// Loại vị trí (số).
  @JsonKey(name: 'LocationType')
  int? get locationType;
  @override

  /// Part number.
  @JsonKey(name: 'PartNumber')
  String? get partNumber;
  @override

  /// Id kệ.
  @JsonKey(name: 'RackID')
  int? get rackId;
  @override

  /// Mã kệ.
  @JsonKey(name: 'RackCode')
  String? get rackCode;
  @override

  /// Tên kệ.
  @JsonKey(name: 'RackName')
  String? get rackName;
  @override

  /// Id giá.
  @JsonKey(name: 'ShelfID')
  int? get shelfId;
  @override

  /// Mã giá.
  @JsonKey(name: 'ShelfCode')
  String? get shelfCode;
  @override

  /// Tên giá.
  @JsonKey(name: 'ShelfName')
  String? get shelfName;
  @override

  /// Id vị trí.
  @JsonKey(name: 'ProductLocationID')
  int? get productLocationId;
  @override

  /// Mã vị trí.
  @JsonKey(name: 'LocationCode')
  String? get locationCode;
  @override

  /// Tên vị trí.
  @JsonKey(name: 'LocationName')
  String? get locationName;
  @override

  /// Địa chỉ lưu kho (ô lưu trữ).
  @JsonKey(name: 'AddressBox')
  String? get addressBox;
  @override

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId;
  @override
  @JsonKey(ignore: true)
  _$$ProductLookupItemImplCopyWith<_$ProductLookupItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductLocationQr _$ProductLocationQrFromJson(Map<String, dynamic> json) {
  return _ProductLocationQr.fromJson(json);
}

/// @nodoc
mixin _$ProductLocationQr {
  /// Id bản ghi mã QR.
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Trạng thái mã QR (1 = trong kho).
  @JsonKey(name: 'Status')
  int? get status => throw _privateConstructorUsedError;

  /// Id sản phẩm RTC.
  @JsonKey(name: 'ProductRTCID')
  int? get productRtcId => throw _privateConstructorUsedError;

  /// Mã QR sản phẩm.
  @JsonKey(name: 'ProductQRCode')
  String? get productQrCode => throw _privateConstructorUsedError;

  /// Mã serial hệ thống.
  @JsonKey(name: 'Serial')
  String? get serial => throw _privateConstructorUsedError;

  /// Số serial.
  @JsonKey(name: 'SerialNumber')
  String? get serialNumber => throw _privateConstructorUsedError;

  /// Part number.
  @JsonKey(name: 'PartNumber')
  String? get partNumber => throw _privateConstructorUsedError;

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId => throw _privateConstructorUsedError;

  /// Id ô vị trí (Modula) chi tiết đang gán.
  @JsonKey(name: 'ModulaLocationDetailID')
  int? get modulaLocationDetailId => throw _privateConstructorUsedError;

  /// Bản ghi đã bị xoá hay chưa.
  @JsonKey(name: 'IsDeleted')
  bool? get isDeleted => throw _privateConstructorUsedError;

  /// Mã sản phẩm.
  @JsonKey(name: 'ProductCode')
  String? get productCode => throw _privateConstructorUsedError;

  /// Tên sản phẩm.
  @JsonKey(name: 'ProductName')
  String? get productName => throw _privateConstructorUsedError;

  /// Mã nội bộ sản phẩm.
  @JsonKey(name: 'ProductCodeRTC')
  String? get productCodeRtc => throw _privateConstructorUsedError;

  /// Danh sách mã vị trí hiện tại, phân tách bởi dấu phẩy.
  ///
  /// Vd. `K10.T4.VT1, T? CO KHÍ, K9.T3.VT8`.
  @JsonKey(name: 'LocationCode')
  String? get locationCode => throw _privateConstructorUsedError;

  /// Địa chỉ lưu kho (ô lưu trữ) hiện tại.
  ///
  /// Vd. `Kệ 10 - Tầng 4 - Vị trí 1, TỦ CƠ KHÍ, Kệ 9 - Tầng 3 - Vị trí 8`.
  @JsonKey(name: 'AddressBox')
  String? get addressBox => throw _privateConstructorUsedError;

  /// Ghi chú của sản phẩm.
  @JsonKey(name: 'Note')
  String? get note => throw _privateConstructorUsedError;

  /// Nhãn trạng thái mã QR (vd. `Trong kho`).
  @JsonKey(name: 'StatusText')
  String? get statusText => throw _privateConstructorUsedError;

  /// Tên vị trí Modula hiện tại.
  @JsonKey(name: 'ModulaLocationName')
  String? get modulaLocationName => throw _privateConstructorUsedError;

  /// Vị trí hiện tại đã map từ sản phẩm ở màn tra cứu.
  ///
  /// Không từ API — được ghi đè khi bloc ghép với danh sách sản phẩm màn
  /// trước để có đường dẫn đầy đủ (kệ › giá › mã vị trí).
  String? get currentLocation => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductLocationQrCopyWith<ProductLocationQr> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductLocationQrCopyWith<$Res> {
  factory $ProductLocationQrCopyWith(
          ProductLocationQr value, $Res Function(ProductLocationQr) then) =
      _$ProductLocationQrCopyWithImpl<$Res, ProductLocationQr>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'Status') int? status,
      @JsonKey(name: 'ProductRTCID') int? productRtcId,
      @JsonKey(name: 'ProductQRCode') String? productQrCode,
      @JsonKey(name: 'Serial') String? serial,
      @JsonKey(name: 'SerialNumber') String? serialNumber,
      @JsonKey(name: 'PartNumber') String? partNumber,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'ModulaLocationDetailID') int? modulaLocationDetailId,
      @JsonKey(name: 'IsDeleted') bool? isDeleted,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'ProductCodeRTC') String? productCodeRtc,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'StatusText') String? statusText,
      @JsonKey(name: 'ModulaLocationName') String? modulaLocationName,
      String? currentLocation});
}

/// @nodoc
class _$ProductLocationQrCopyWithImpl<$Res, $Val extends ProductLocationQr>
    implements $ProductLocationQrCopyWith<$Res> {
  _$ProductLocationQrCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? status = freezed,
    Object? productRtcId = freezed,
    Object? productQrCode = freezed,
    Object? serial = freezed,
    Object? serialNumber = freezed,
    Object? partNumber = freezed,
    Object? warehouseId = freezed,
    Object? modulaLocationDetailId = freezed,
    Object? isDeleted = freezed,
    Object? productCode = freezed,
    Object? productName = freezed,
    Object? productCodeRtc = freezed,
    Object? locationCode = freezed,
    Object? addressBox = freezed,
    Object? note = freezed,
    Object? statusText = freezed,
    Object? modulaLocationName = freezed,
    Object? currentLocation = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      productRtcId: freezed == productRtcId
          ? _value.productRtcId
          : productRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productQrCode: freezed == productQrCode
          ? _value.productQrCode
          : productQrCode // ignore: cast_nullable_to_non_nullable
              as String?,
      serial: freezed == serial
          ? _value.serial
          : serial // ignore: cast_nullable_to_non_nullable
              as String?,
      serialNumber: freezed == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      partNumber: freezed == partNumber
          ? _value.partNumber
          : partNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      modulaLocationDetailId: freezed == modulaLocationDetailId
          ? _value.modulaLocationDetailId
          : modulaLocationDetailId // ignore: cast_nullable_to_non_nullable
              as int?,
      isDeleted: freezed == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool?,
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
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      addressBox: freezed == addressBox
          ? _value.addressBox
          : addressBox // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      statusText: freezed == statusText
          ? _value.statusText
          : statusText // ignore: cast_nullable_to_non_nullable
              as String?,
      modulaLocationName: freezed == modulaLocationName
          ? _value.modulaLocationName
          : modulaLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      currentLocation: freezed == currentLocation
          ? _value.currentLocation
          : currentLocation // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductLocationQrImplCopyWith<$Res>
    implements $ProductLocationQrCopyWith<$Res> {
  factory _$$ProductLocationQrImplCopyWith(_$ProductLocationQrImpl value,
          $Res Function(_$ProductLocationQrImpl) then) =
      __$$ProductLocationQrImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'Status') int? status,
      @JsonKey(name: 'ProductRTCID') int? productRtcId,
      @JsonKey(name: 'ProductQRCode') String? productQrCode,
      @JsonKey(name: 'Serial') String? serial,
      @JsonKey(name: 'SerialNumber') String? serialNumber,
      @JsonKey(name: 'PartNumber') String? partNumber,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'ModulaLocationDetailID') int? modulaLocationDetailId,
      @JsonKey(name: 'IsDeleted') bool? isDeleted,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'ProductCodeRTC') String? productCodeRtc,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'StatusText') String? statusText,
      @JsonKey(name: 'ModulaLocationName') String? modulaLocationName,
      String? currentLocation});
}

/// @nodoc
class __$$ProductLocationQrImplCopyWithImpl<$Res>
    extends _$ProductLocationQrCopyWithImpl<$Res, _$ProductLocationQrImpl>
    implements _$$ProductLocationQrImplCopyWith<$Res> {
  __$$ProductLocationQrImplCopyWithImpl(_$ProductLocationQrImpl _value,
      $Res Function(_$ProductLocationQrImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? status = freezed,
    Object? productRtcId = freezed,
    Object? productQrCode = freezed,
    Object? serial = freezed,
    Object? serialNumber = freezed,
    Object? partNumber = freezed,
    Object? warehouseId = freezed,
    Object? modulaLocationDetailId = freezed,
    Object? isDeleted = freezed,
    Object? productCode = freezed,
    Object? productName = freezed,
    Object? productCodeRtc = freezed,
    Object? locationCode = freezed,
    Object? addressBox = freezed,
    Object? note = freezed,
    Object? statusText = freezed,
    Object? modulaLocationName = freezed,
    Object? currentLocation = freezed,
  }) {
    return _then(_$ProductLocationQrImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      productRtcId: freezed == productRtcId
          ? _value.productRtcId
          : productRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productQrCode: freezed == productQrCode
          ? _value.productQrCode
          : productQrCode // ignore: cast_nullable_to_non_nullable
              as String?,
      serial: freezed == serial
          ? _value.serial
          : serial // ignore: cast_nullable_to_non_nullable
              as String?,
      serialNumber: freezed == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      partNumber: freezed == partNumber
          ? _value.partNumber
          : partNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      modulaLocationDetailId: freezed == modulaLocationDetailId
          ? _value.modulaLocationDetailId
          : modulaLocationDetailId // ignore: cast_nullable_to_non_nullable
              as int?,
      isDeleted: freezed == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool?,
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
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      addressBox: freezed == addressBox
          ? _value.addressBox
          : addressBox // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      statusText: freezed == statusText
          ? _value.statusText
          : statusText // ignore: cast_nullable_to_non_nullable
              as String?,
      modulaLocationName: freezed == modulaLocationName
          ? _value.modulaLocationName
          : modulaLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      currentLocation: freezed == currentLocation
          ? _value.currentLocation
          : currentLocation // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductLocationQrImpl implements _ProductLocationQr {
  const _$ProductLocationQrImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'Status') this.status,
      @JsonKey(name: 'ProductRTCID') this.productRtcId,
      @JsonKey(name: 'ProductQRCode') this.productQrCode,
      @JsonKey(name: 'Serial') this.serial,
      @JsonKey(name: 'SerialNumber') this.serialNumber,
      @JsonKey(name: 'PartNumber') this.partNumber,
      @JsonKey(name: 'WarehouseID') this.warehouseId,
      @JsonKey(name: 'ModulaLocationDetailID') this.modulaLocationDetailId,
      @JsonKey(name: 'IsDeleted') this.isDeleted,
      @JsonKey(name: 'ProductCode') this.productCode,
      @JsonKey(name: 'ProductName') this.productName,
      @JsonKey(name: 'ProductCodeRTC') this.productCodeRtc,
      @JsonKey(name: 'LocationCode') this.locationCode,
      @JsonKey(name: 'AddressBox') this.addressBox,
      @JsonKey(name: 'Note') this.note,
      @JsonKey(name: 'StatusText') this.statusText,
      @JsonKey(name: 'ModulaLocationName') this.modulaLocationName,
      this.currentLocation});

  factory _$ProductLocationQrImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductLocationQrImplFromJson(json);

  /// Id bản ghi mã QR.
  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Trạng thái mã QR (1 = trong kho).
  @override
  @JsonKey(name: 'Status')
  final int? status;

  /// Id sản phẩm RTC.
  @override
  @JsonKey(name: 'ProductRTCID')
  final int? productRtcId;

  /// Mã QR sản phẩm.
  @override
  @JsonKey(name: 'ProductQRCode')
  final String? productQrCode;

  /// Mã serial hệ thống.
  @override
  @JsonKey(name: 'Serial')
  final String? serial;

  /// Số serial.
  @override
  @JsonKey(name: 'SerialNumber')
  final String? serialNumber;

  /// Part number.
  @override
  @JsonKey(name: 'PartNumber')
  final String? partNumber;

  /// Id kho.
  @override
  @JsonKey(name: 'WarehouseID')
  final int? warehouseId;

  /// Id ô vị trí (Modula) chi tiết đang gán.
  @override
  @JsonKey(name: 'ModulaLocationDetailID')
  final int? modulaLocationDetailId;

  /// Bản ghi đã bị xoá hay chưa.
  @override
  @JsonKey(name: 'IsDeleted')
  final bool? isDeleted;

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

  /// Danh sách mã vị trí hiện tại, phân tách bởi dấu phẩy.
  ///
  /// Vd. `K10.T4.VT1, T? CO KHÍ, K9.T3.VT8`.
  @override
  @JsonKey(name: 'LocationCode')
  final String? locationCode;

  /// Địa chỉ lưu kho (ô lưu trữ) hiện tại.
  ///
  /// Vd. `Kệ 10 - Tầng 4 - Vị trí 1, TỦ CƠ KHÍ, Kệ 9 - Tầng 3 - Vị trí 8`.
  @override
  @JsonKey(name: 'AddressBox')
  final String? addressBox;

  /// Ghi chú của sản phẩm.
  @override
  @JsonKey(name: 'Note')
  final String? note;

  /// Nhãn trạng thái mã QR (vd. `Trong kho`).
  @override
  @JsonKey(name: 'StatusText')
  final String? statusText;

  /// Tên vị trí Modula hiện tại.
  @override
  @JsonKey(name: 'ModulaLocationName')
  final String? modulaLocationName;

  /// Vị trí hiện tại đã map từ sản phẩm ở màn tra cứu.
  ///
  /// Không từ API — được ghi đè khi bloc ghép với danh sách sản phẩm màn
  /// trước để có đường dẫn đầy đủ (kệ › giá › mã vị trí).
  @override
  final String? currentLocation;

  @override
  String toString() {
    return 'ProductLocationQr(id: $id, status: $status, productRtcId: $productRtcId, productQrCode: $productQrCode, serial: $serial, serialNumber: $serialNumber, partNumber: $partNumber, warehouseId: $warehouseId, modulaLocationDetailId: $modulaLocationDetailId, isDeleted: $isDeleted, productCode: $productCode, productName: $productName, productCodeRtc: $productCodeRtc, locationCode: $locationCode, addressBox: $addressBox, note: $note, statusText: $statusText, modulaLocationName: $modulaLocationName, currentLocation: $currentLocation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductLocationQrImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.productRtcId, productRtcId) ||
                other.productRtcId == productRtcId) &&
            (identical(other.productQrCode, productQrCode) ||
                other.productQrCode == productQrCode) &&
            (identical(other.serial, serial) || other.serial == serial) &&
            (identical(other.serialNumber, serialNumber) ||
                other.serialNumber == serialNumber) &&
            (identical(other.partNumber, partNumber) ||
                other.partNumber == partNumber) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            (identical(other.modulaLocationDetailId, modulaLocationDetailId) ||
                other.modulaLocationDetailId == modulaLocationDetailId) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted) &&
            (identical(other.productCode, productCode) ||
                other.productCode == productCode) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.productCodeRtc, productCodeRtc) ||
                other.productCodeRtc == productCodeRtc) &&
            (identical(other.locationCode, locationCode) ||
                other.locationCode == locationCode) &&
            (identical(other.addressBox, addressBox) ||
                other.addressBox == addressBox) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.statusText, statusText) ||
                other.statusText == statusText) &&
            (identical(other.modulaLocationName, modulaLocationName) ||
                other.modulaLocationName == modulaLocationName) &&
            (identical(other.currentLocation, currentLocation) ||
                other.currentLocation == currentLocation));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        status,
        productRtcId,
        productQrCode,
        serial,
        serialNumber,
        partNumber,
        warehouseId,
        modulaLocationDetailId,
        isDeleted,
        productCode,
        productName,
        productCodeRtc,
        locationCode,
        addressBox,
        note,
        statusText,
        modulaLocationName,
        currentLocation
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductLocationQrImplCopyWith<_$ProductLocationQrImpl> get copyWith =>
      __$$ProductLocationQrImplCopyWithImpl<_$ProductLocationQrImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductLocationQrImplToJson(
      this,
    );
  }
}

abstract class _ProductLocationQr implements ProductLocationQr {
  const factory _ProductLocationQr(
      {@JsonKey(name: 'ID') final int? id,
      @JsonKey(name: 'Status') final int? status,
      @JsonKey(name: 'ProductRTCID') final int? productRtcId,
      @JsonKey(name: 'ProductQRCode') final String? productQrCode,
      @JsonKey(name: 'Serial') final String? serial,
      @JsonKey(name: 'SerialNumber') final String? serialNumber,
      @JsonKey(name: 'PartNumber') final String? partNumber,
      @JsonKey(name: 'WarehouseID') final int? warehouseId,
      @JsonKey(name: 'ModulaLocationDetailID')
      final int? modulaLocationDetailId,
      @JsonKey(name: 'IsDeleted') final bool? isDeleted,
      @JsonKey(name: 'ProductCode') final String? productCode,
      @JsonKey(name: 'ProductName') final String? productName,
      @JsonKey(name: 'ProductCodeRTC') final String? productCodeRtc,
      @JsonKey(name: 'LocationCode') final String? locationCode,
      @JsonKey(name: 'AddressBox') final String? addressBox,
      @JsonKey(name: 'Note') final String? note,
      @JsonKey(name: 'StatusText') final String? statusText,
      @JsonKey(name: 'ModulaLocationName') final String? modulaLocationName,
      final String? currentLocation}) = _$ProductLocationQrImpl;

  factory _ProductLocationQr.fromJson(Map<String, dynamic> json) =
      _$ProductLocationQrImpl.fromJson;

  @override

  /// Id bản ghi mã QR.
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Trạng thái mã QR (1 = trong kho).
  @JsonKey(name: 'Status')
  int? get status;
  @override

  /// Id sản phẩm RTC.
  @JsonKey(name: 'ProductRTCID')
  int? get productRtcId;
  @override

  /// Mã QR sản phẩm.
  @JsonKey(name: 'ProductQRCode')
  String? get productQrCode;
  @override

  /// Mã serial hệ thống.
  @JsonKey(name: 'Serial')
  String? get serial;
  @override

  /// Số serial.
  @JsonKey(name: 'SerialNumber')
  String? get serialNumber;
  @override

  /// Part number.
  @JsonKey(name: 'PartNumber')
  String? get partNumber;
  @override

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId;
  @override

  /// Id ô vị trí (Modula) chi tiết đang gán.
  @JsonKey(name: 'ModulaLocationDetailID')
  int? get modulaLocationDetailId;
  @override

  /// Bản ghi đã bị xoá hay chưa.
  @JsonKey(name: 'IsDeleted')
  bool? get isDeleted;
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

  /// Danh sách mã vị trí hiện tại, phân tách bởi dấu phẩy.
  ///
  /// Vd. `K10.T4.VT1, T? CO KHÍ, K9.T3.VT8`.
  @JsonKey(name: 'LocationCode')
  String? get locationCode;
  @override

  /// Địa chỉ lưu kho (ô lưu trữ) hiện tại.
  ///
  /// Vd. `Kệ 10 - Tầng 4 - Vị trí 1, TỦ CƠ KHÍ, Kệ 9 - Tầng 3 - Vị trí 8`.
  @JsonKey(name: 'AddressBox')
  String? get addressBox;
  @override

  /// Ghi chú của sản phẩm.
  @JsonKey(name: 'Note')
  String? get note;
  @override

  /// Nhãn trạng thái mã QR (vd. `Trong kho`).
  @JsonKey(name: 'StatusText')
  String? get statusText;
  @override

  /// Tên vị trí Modula hiện tại.
  @JsonKey(name: 'ModulaLocationName')
  String? get modulaLocationName;
  @override

  /// Vị trí hiện tại đã map từ sản phẩm ở màn tra cứu.
  ///
  /// Không từ API — được ghi đè khi bloc ghép với danh sách sản phẩm màn
  /// trước để có đường dẫn đầy đủ (kệ › giá › mã vị trí).
  String? get currentLocation;
  @override
  @JsonKey(ignore: true)
  _$$ProductLocationQrImplCopyWith<_$ProductLocationQrImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AssignQrcodeLocationsRequest _$AssignQrcodeLocationsRequestFromJson(
    Map<String, dynamic> json) {
  return _AssignQrcodeLocationsRequest.fromJson(json);
}

/// @nodoc
mixin _$AssignQrcodeLocationsRequest {
  /// Id kho (kho demo dùng `1`).
  @JsonKey(name: 'warehouseID')
  int get warehouseID => throw _privateConstructorUsedError;

  /// Danh sách id mã QR sản phẩm cần chuyển.
  @JsonKey(name: 'productRTCQRCodeIDs')
  List<int> get productRTCQRCodeIDs => throw _privateConstructorUsedError;

  /// Danh sách id vị trí đích.
  @JsonKey(name: 'locationIDs')
  List<int> get locationIDs => throw _privateConstructorUsedError;

  /// Thay thế các vị trí hiện tại của mã QR hay không.
  @JsonKey(name: 'replaceExisting')
  bool get replaceExisting => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AssignQrcodeLocationsRequestCopyWith<AssignQrcodeLocationsRequest>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AssignQrcodeLocationsRequestCopyWith<$Res> {
  factory $AssignQrcodeLocationsRequestCopyWith(
          AssignQrcodeLocationsRequest value,
          $Res Function(AssignQrcodeLocationsRequest) then) =
      _$AssignQrcodeLocationsRequestCopyWithImpl<$Res,
          AssignQrcodeLocationsRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'warehouseID') int warehouseID,
      @JsonKey(name: 'productRTCQRCodeIDs') List<int> productRTCQRCodeIDs,
      @JsonKey(name: 'locationIDs') List<int> locationIDs,
      @JsonKey(name: 'replaceExisting') bool replaceExisting});
}

/// @nodoc
class _$AssignQrcodeLocationsRequestCopyWithImpl<$Res,
        $Val extends AssignQrcodeLocationsRequest>
    implements $AssignQrcodeLocationsRequestCopyWith<$Res> {
  _$AssignQrcodeLocationsRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? warehouseID = null,
    Object? productRTCQRCodeIDs = null,
    Object? locationIDs = null,
    Object? replaceExisting = null,
  }) {
    return _then(_value.copyWith(
      warehouseID: null == warehouseID
          ? _value.warehouseID
          : warehouseID // ignore: cast_nullable_to_non_nullable
              as int,
      productRTCQRCodeIDs: null == productRTCQRCodeIDs
          ? _value.productRTCQRCodeIDs
          : productRTCQRCodeIDs // ignore: cast_nullable_to_non_nullable
              as List<int>,
      locationIDs: null == locationIDs
          ? _value.locationIDs
          : locationIDs // ignore: cast_nullable_to_non_nullable
              as List<int>,
      replaceExisting: null == replaceExisting
          ? _value.replaceExisting
          : replaceExisting // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AssignQrcodeLocationsRequestImplCopyWith<$Res>
    implements $AssignQrcodeLocationsRequestCopyWith<$Res> {
  factory _$$AssignQrcodeLocationsRequestImplCopyWith(
          _$AssignQrcodeLocationsRequestImpl value,
          $Res Function(_$AssignQrcodeLocationsRequestImpl) then) =
      __$$AssignQrcodeLocationsRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'warehouseID') int warehouseID,
      @JsonKey(name: 'productRTCQRCodeIDs') List<int> productRTCQRCodeIDs,
      @JsonKey(name: 'locationIDs') List<int> locationIDs,
      @JsonKey(name: 'replaceExisting') bool replaceExisting});
}

/// @nodoc
class __$$AssignQrcodeLocationsRequestImplCopyWithImpl<$Res>
    extends _$AssignQrcodeLocationsRequestCopyWithImpl<$Res,
        _$AssignQrcodeLocationsRequestImpl>
    implements _$$AssignQrcodeLocationsRequestImplCopyWith<$Res> {
  __$$AssignQrcodeLocationsRequestImplCopyWithImpl(
      _$AssignQrcodeLocationsRequestImpl _value,
      $Res Function(_$AssignQrcodeLocationsRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? warehouseID = null,
    Object? productRTCQRCodeIDs = null,
    Object? locationIDs = null,
    Object? replaceExisting = null,
  }) {
    return _then(_$AssignQrcodeLocationsRequestImpl(
      warehouseID: null == warehouseID
          ? _value.warehouseID
          : warehouseID // ignore: cast_nullable_to_non_nullable
              as int,
      productRTCQRCodeIDs: null == productRTCQRCodeIDs
          ? _value._productRTCQRCodeIDs
          : productRTCQRCodeIDs // ignore: cast_nullable_to_non_nullable
              as List<int>,
      locationIDs: null == locationIDs
          ? _value._locationIDs
          : locationIDs // ignore: cast_nullable_to_non_nullable
              as List<int>,
      replaceExisting: null == replaceExisting
          ? _value.replaceExisting
          : replaceExisting // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AssignQrcodeLocationsRequestImpl
    implements _AssignQrcodeLocationsRequest {
  const _$AssignQrcodeLocationsRequestImpl(
      {@JsonKey(name: 'warehouseID') required this.warehouseID,
      @JsonKey(name: 'productRTCQRCodeIDs')
      required final List<int> productRTCQRCodeIDs,
      @JsonKey(name: 'locationIDs') required final List<int> locationIDs,
      @JsonKey(name: 'replaceExisting') required this.replaceExisting})
      : _productRTCQRCodeIDs = productRTCQRCodeIDs,
        _locationIDs = locationIDs;

  factory _$AssignQrcodeLocationsRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$AssignQrcodeLocationsRequestImplFromJson(json);

  /// Id kho (kho demo dùng `1`).
  @override
  @JsonKey(name: 'warehouseID')
  final int warehouseID;

  /// Danh sách id mã QR sản phẩm cần chuyển.
  final List<int> _productRTCQRCodeIDs;

  /// Danh sách id mã QR sản phẩm cần chuyển.
  @override
  @JsonKey(name: 'productRTCQRCodeIDs')
  List<int> get productRTCQRCodeIDs {
    if (_productRTCQRCodeIDs is EqualUnmodifiableListView)
      return _productRTCQRCodeIDs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_productRTCQRCodeIDs);
  }

  /// Danh sách id vị trí đích.
  final List<int> _locationIDs;

  /// Danh sách id vị trí đích.
  @override
  @JsonKey(name: 'locationIDs')
  List<int> get locationIDs {
    if (_locationIDs is EqualUnmodifiableListView) return _locationIDs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_locationIDs);
  }

  /// Thay thế các vị trí hiện tại của mã QR hay không.
  @override
  @JsonKey(name: 'replaceExisting')
  final bool replaceExisting;

  @override
  String toString() {
    return 'AssignQrcodeLocationsRequest(warehouseID: $warehouseID, productRTCQRCodeIDs: $productRTCQRCodeIDs, locationIDs: $locationIDs, replaceExisting: $replaceExisting)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssignQrcodeLocationsRequestImpl &&
            (identical(other.warehouseID, warehouseID) ||
                other.warehouseID == warehouseID) &&
            const DeepCollectionEquality()
                .equals(other._productRTCQRCodeIDs, _productRTCQRCodeIDs) &&
            const DeepCollectionEquality()
                .equals(other._locationIDs, _locationIDs) &&
            (identical(other.replaceExisting, replaceExisting) ||
                other.replaceExisting == replaceExisting));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      warehouseID,
      const DeepCollectionEquality().hash(_productRTCQRCodeIDs),
      const DeepCollectionEquality().hash(_locationIDs),
      replaceExisting);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AssignQrcodeLocationsRequestImplCopyWith<
          _$AssignQrcodeLocationsRequestImpl>
      get copyWith => __$$AssignQrcodeLocationsRequestImplCopyWithImpl<
          _$AssignQrcodeLocationsRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AssignQrcodeLocationsRequestImplToJson(
      this,
    );
  }
}

abstract class _AssignQrcodeLocationsRequest
    implements AssignQrcodeLocationsRequest {
  const factory _AssignQrcodeLocationsRequest(
          {@JsonKey(name: 'warehouseID') required final int warehouseID,
          @JsonKey(name: 'productRTCQRCodeIDs')
          required final List<int> productRTCQRCodeIDs,
          @JsonKey(name: 'locationIDs') required final List<int> locationIDs,
          @JsonKey(name: 'replaceExisting')
          required final bool replaceExisting}) =
      _$AssignQrcodeLocationsRequestImpl;

  factory _AssignQrcodeLocationsRequest.fromJson(Map<String, dynamic> json) =
      _$AssignQrcodeLocationsRequestImpl.fromJson;

  @override

  /// Id kho (kho demo dùng `1`).
  @JsonKey(name: 'warehouseID')
  int get warehouseID;
  @override

  /// Danh sách id mã QR sản phẩm cần chuyển.
  @JsonKey(name: 'productRTCQRCodeIDs')
  List<int> get productRTCQRCodeIDs;
  @override

  /// Danh sách id vị trí đích.
  @JsonKey(name: 'locationIDs')
  List<int> get locationIDs;
  @override

  /// Thay thế các vị trí hiện tại của mã QR hay không.
  @JsonKey(name: 'replaceExisting')
  bool get replaceExisting;
  @override
  @JsonKey(ignore: true)
  _$$AssignQrcodeLocationsRequestImplCopyWith<
          _$AssignQrcodeLocationsRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
